From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Wed, 03 Sep 2025 13:01:54 +0000
Message-ID: <405028.rc2318911206@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.8e15605fd2a5@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.8e15605fd2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2318911206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yoctopuce/default.nix b/pkgs/development/python-modules/yoctopuce/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  pythonImportsCheck = [ "yoctopuce" ];
> +
> +  meta = {
> +    homepage = "https://www.yoctopuce.com/EN/doc/reference/yoctolib-python-EN.html";
> +    changelog = "https://www.yoctopuce.com/EN/release_notes.php?sessionid=-1&file=YoctoLib.python.57762.zip";
> +    description = "Official Yoctopuce Library for Python";
> +    license = "See readme.md";

This is not a valid license. Also this sounds like it could be unfree.
