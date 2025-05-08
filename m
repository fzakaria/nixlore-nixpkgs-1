From: "mikatammi" <mikatammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: fix cross compilation, enable strictDeps
Date: Thu, 08 May 2025 20:24:22 +0000
Message-ID: <396996.c2864218021@nixpkgs.nixlore.dev>
In-Reply-To: <396996@nixpkgs.nixlore.dev>
References: <396996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396996#issuecomment-2864218021
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we please backport this to nixos-24.11 ?

The workaround for the time being:
```
programs.nano.enable = false;
```
