From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comictagger: init at 1.5.5
Date: Thu, 16 Jan 2025 14:17:47 +0000
Message-ID: <361155.rc1918641391@nixpkgs.nixlore.dev>
In-Reply-To: <361155.patch.ad4237d85329@nixpkgs.nixlore.dev>
References: <361155@nixpkgs.nixlore.dev> <361155.patch.ad4237d85329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361155#discussion_r1918641391
X-GitHub-Login: FliegendeWurst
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

Is unrar vendored? I don't see it in the package definition.
