From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kube-review: init at 0.4.0
Date: Mon, 17 Feb 2025 14:20:23 +0000
Message-ID: <382713.rc1958319298@nixpkgs.nixlore.dev>
In-Reply-To: <382713.patch.ebd23f3d766f@nixpkgs.nixlore.dev>
References: <382713@nixpkgs.nixlore.dev> <382713.patch.ebd23f3d766f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382713#discussion_r1958319298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kube-review/package.nix b/pkgs/by-name/ku/kube-review/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "kube-review";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "anderseknert";
> +    repo = pname;

```suggestion
    repo = "kube-review";
```
