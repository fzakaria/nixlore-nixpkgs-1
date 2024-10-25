From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: github template for build failures could be more clear about getting `meta.maintainers`
Date: Fri, 25 Oct 2024 18:33:43 +0000
Message-ID: <351245.c2438559527@nixpkgs.nixlore.dev>
In-Reply-To: <351245@nixpkgs.nixlore.dev>
References: <351245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351245#issuecomment-2438559527
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is:

```
nix eval nixpkgs#${pkg}.meta.maintainers --apply 'builtins.catAttrs "github"'
```
