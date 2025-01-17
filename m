From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Fri, 17 Jan 2025 15:54:09 +0000
Message-ID: <361155.rc1920394644@nixpkgs.nixlore.dev>
In-Reply-To: <361155.rc1918641391@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.rc1918641391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r1920394644
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unrar2-cffi/default.nix b/pkgs/development/python-modules/unrar2-cffi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = {
> +    description = "Read RAR file from python -- cffi edition";
> +    homepage = "https://github.com/noaione/unrar2-cffi";
> +    changelog = "https://github.com/noaione/unrar2-cffi/releases/tag/v${version}";
> +    license = with lib; [
> +      licenses.asl20
> +      licenses.unfreeRedistributable # for including unrar

Yeah, it's built by unrar2-cffi to support the FFI. I believe the unrar source is shipped as part of the pypi package.
