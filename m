From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opengfw: init at 0.4.0 (+NixOS module)
Date: Wed, 24 Jul 2024 02:36:46 +0000
Message-ID: <290008.rc1689031807@nixpkgs.nixlore.dev>
In-Reply-To: <290008.patch.acc3e4e67816@nixpkgs.nixlore.dev>
References: <290008@nixpkgs.nixlore.dev> <290008.patch.acc3e4e67816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290008#discussion_r1689031807
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengfw/package.nix b/pkgs/by-name/op/opengfw/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +let
> +  pname = "opengfw";
> +  version = "0.4.0";
> +in
> +buildGoModule rec {

```suggestion
buildGoModule {
```

We are already using a `let` binding here so `rec` is not needed
