From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 12:54:27 +0000
Message-ID: <402019.rc2197658000@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.b86b6dbe1e73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197658000
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/generic.nix b/pkgs/by-name/de/depthai-core/generic.nix
> @@ -0,0 +1,315 @@
> [...]
> +    );
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "DEPTHAI_ENABLE_LIBUSB" true)
> +    (lib.cmakeBool "DEPTHAI_XLINK_LOCAL" false)
> +    (lib.cmakeBool "DEPTHAI_FETCH_ARTIFACTS" false)
> +    (lib.cmakeBool "DEPTHAI_ENABLE_3RDPARTY" false)
> +    (lib.cmakeBool "DEPTHAI_ENABLE_FW_DOWNLOAD" false)

What do these do? Please add comments for each of them explaining what it is that the flag does and why it's disabled.
