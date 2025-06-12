From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rosbags: init at 0.10.11
Date: Thu, 12 Jun 2025 22:54:27 +0000
Message-ID: <416210.rc2143783152@nixpkgs.nixlore.dev>
In-Reply-To: <416210.patch.d600ebaa1bf5@nixpkgs.nixlore.dev>
References: <416210@nixpkgs.nixlore.dev> <416210.patch.d600ebaa1bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416210#discussion_r2143783152
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pythonImportsCheck = [
> +    "rosbags"
> +  ];
> +
> +  meta = {
> +    description = "Pure Python library to read, modify, convert, and write rosbag files";
> +    homepage = "https://gitlab.com/ternaris/rosbags";
> +    changelog = "https://gitlab.com/ternaris/rosbags/-/blob/${src.rev}/CHANGES.rst";

```suggestion
    changelog = "https://gitlab.com/ternaris/rosbags/-/blob/${src.tag}/CHANGES.rst";
```
