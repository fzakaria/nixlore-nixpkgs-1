From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-python: init at 0.1.12
Date: Tue, 12 Nov 2024 15:45:46 +0000
Message-ID: <288952.rc1838336288@nixpkgs.nixlore.dev>
In-Reply-To: <288952.patch.09fa1c430715@nixpkgs.nixlore.dev>
References: <288952@nixpkgs.nixlore.dev> <288952.patch.09fa1c430715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288952#discussion_r1838336288
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rclone-python/default.nix b/pkgs/development/python-modules/rclone-python/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  # tests require working internet connection
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "rclone_python" ];
> +
> +  meta = {
> +    description = "A python wrapper for rclone that makes rclone's functionality usable in python.";

```suggestion
    description = "Python wrapper for rclone";
```
