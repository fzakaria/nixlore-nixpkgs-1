From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Thu, 20 Mar 2025 18:21:38 +0000
Message-ID: <388735.rc2006213464@nixpkgs.nixlore.dev>
In-Reply-To: <388735.patch.81b8490b10cb@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev> <388735.patch.81b8490b10cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2006213464
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    repo = "unsloth-zoo";
> +    owner = "unslothai";
> +    rev = "31fce522e291e95c3829dc8cc8ac29e03e6c0580";
> +    sha256 = "sha256-GGh5B1JF+Q0nRhpUqq7EkwN8X55dUtcZ1/9nmyYpmfQ=";
> +    # For patching the requirement for deprecated protobuf<4
> +    # owner = "hoh";
> +    # rev = "52c560bc1084222a78a2e2497b13294abf13340e";
> +    # hash = "sha256-bvIE6dvoVEsdTPuk7ILrpyCIhjHQGb+KRG0XNtyvwfE=";

```suggestion
```
Since you already have the fix commented below, I believe this can can be removed
