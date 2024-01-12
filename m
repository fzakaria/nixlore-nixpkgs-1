From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Fri, 12 Jan 2024 13:34:12 +0000
Message-ID: <277620.c1889221380@nixpkgs.nixlore.dev>
In-Reply-To: <277620@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#issuecomment-1889221380
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Worth fixing the `nixos/modules/security/pam.nix: assertion = config.security.pam.enableSSHAgentAuth -> config.services.openssh.authorizedKeysFiles != [];` as well? Otherwise my default `system` build issues a warning as:

That was fixed in #279650, which was merged less than 2h after this PR and over 2h before your message.
Sorry you ran into the issue, though it should be fixed in all the following branches:
- `master`, `nixpkgs-unstable` and `nixos-unstable-small` (both PRs present, going by nixtracker.org)
- `nixos-unstable` and any stable release (neither PR present)
