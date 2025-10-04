From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Sat, 04 Oct 2025 04:33:26 +0000
Message-ID: <318772.rc2403744477@nixpkgs.nixlore.dev>
In-Reply-To: <318772.patch.1162c28d3eef@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev> <318772.patch.1162c28d3eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#discussion_r2403744477
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klassy/package.nix b/pkgs/by-name/kl/klassy/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  pname = "klassy-qt${qtMajorVersion}";
> +  version = "6.3.breeze6.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "paulmcauley";
> +    repo = "klassy";
> +    tag = finalAttrs.version;
> +    hash = "sha256-psXlkTo11e1Yuk85pI1KTRHl0eVdXh0bXcYbnhTa7Qk=";

```suggestion
    hash = "sha256-+bYS2Upr84BS0IdA0HlCK0FF05yIMVbRvB8jlN5EOUM=";
```
