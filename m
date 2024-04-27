From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: Add proper escaping and support for more value types to plugin settings
Date: Sat, 27 Apr 2024 09:13:46 +0000
Message-ID: <286184.c2080426479@nixpkgs.nixlore.dev>
In-Reply-To: <286184@nixpkgs.nixlore.dev>
References: <286184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286184#issuecomment-2080426479
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I submitted a NixOS Mailserver MR to test this MR:
- MR: https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/merge_requests/324
- Hydra jobset: https://hydra.nix-community.org/jobset/simple-nixos-mailserver/324#tabs-evaluations

 Tests are currently failing because of:
```
error: The option `nodes.server.services.dovecot2.sieve.extensions' does not exist.
``` 

@ntninja Could you provide the migration path?
