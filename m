From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Wed, 31 Jan 2024 15:56:04 +0000
Message-ID: <271885.c1919397130@nixpkgs.nixlore.dev>
In-Reply-To: <271885@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#issuecomment-1919397130
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 271885` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- authentik
- authentik-outposts.ldap

ofborg may be misbehaving

@ofborg build authentik authentik-outposts.ldap authentik-outposts.ldap.passthru.tests authentik.passthru.tests
