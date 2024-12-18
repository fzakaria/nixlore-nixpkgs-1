From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Frida-tools update + frida-python update
Date: Wed, 18 Dec 2024 12:55:59 +0000
Message-ID: <362462.rc1890193733@nixpkgs.nixlore.dev>
In-Reply-To: <362462.rc1889205571@nixpkgs.nixlore.dev>
References: <362462@nixpkgs.nixlore.dev> <362462.rc1889205571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362462#discussion_r1890193733
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frida-python/default.nix b/pkgs/development/python-modules/frida-python/default.nix
> @@ -1,67 +1,34 @@
> [...]
>    meta = {
>      description = "Dynamic instrumentation toolkit for developers, reverse-engineers, and security researchers (Python bindings)";
>      homepage = "https://www.frida.re";
>      license = lib.licenses.wxWindows;
>      maintainers = with lib.maintainers; [ s1341 ];
> -    platforms = [ "aarch64-darwin" "x86_64-linux" ];
> +    platforms = [
> +      "aarch64-darwin"

Removed in latest commit.
