From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-zulip-bridge: init at 0.4.1
Date: Sat, 31 Aug 2024 09:03:53 +0000
Message-ID: <337953.rc1739643246@nixpkgs.nixlore.dev>
In-Reply-To: <337953.rc1734915038@nixpkgs.nixlore.dev>
References: <337953@nixpkgs.nixlore.dev> <337953.rc1734915038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337953#discussion_r1739643246
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrixzulipbridge/default.nix b/pkgs/development/python-modules/matrixzulipbridge/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "MatrixZulipBridge";
> +  version = "0.4.1";
> +
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = lib.fakeSha256;

Thank you :D finally, I got it working!

Just wanted to say thank you, I wouldn't have gotten it to work all by myself :D ❤️
