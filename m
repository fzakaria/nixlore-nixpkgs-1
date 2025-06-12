From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rosbags: init at 0.10.11
Date: Thu, 12 Jun 2025 22:54:13 +0000
Message-ID: <416210.rc2143782993@nixpkgs.nixlore.dev>
In-Reply-To: <416210.patch.654c6df53a56@nixpkgs.nixlore.dev>
References: <416210@nixpkgs.nixlore.dev> <416210.patch.654c6df53a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416210#discussion_r2143782993
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/declinate/default.nix b/pkgs/development/python-modules/declinate/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  pythonImportsCheck = [
> +    "declinate"
> +  ];
> +
> +  meta = {
> +    description = "Command line interface generator";
> +    homepage = "https://gitlab.com/ternaris/declinate";
> +    changelog = "https://gitlab.com/ternaris/declinate/-/blob/${src.rev}/CHANGES.rst";

```suggestion
    changelog = "https://gitlab.com/ternaris/declinate/-/blob/${src.tag}/CHANGES.rst";
```
