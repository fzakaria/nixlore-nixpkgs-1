From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] saber: init at 0.25.2
Date: Thu, 14 Nov 2024 08:52:11 +0000
Message-ID: <354119.rc1841800957@nixpkgs.nixlore.dev>
In-Reply-To: <354119.patch.9c45d115d85f@nixpkgs.nixlore.dev>
References: <354119@nixpkgs.nixlore.dev> <354119.patch.9c45d115d85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354119#discussion_r1841800957
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  gitHashes.json2yaml = "sha256-Vb0Bt11OHGX5+lDf8KqYZEGoXleGi5iHXVS2k7CEmDw=";
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  buildInputs = [
> +    gst_all_1.gstreamer.dev

IIRC specifying the `dev` output is not necessary in `buildInputs`
