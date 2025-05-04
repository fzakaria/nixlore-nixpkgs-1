From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] UNFLoader: init at 2.2
Date: Sun, 04 May 2025 21:47:51 +0000
Message-ID: <404193.rc2072721907@nixpkgs.nixlore.dev>
In-Reply-To: <404193.patch.a3702099ff31@nixpkgs.nixlore.dev>
References: <404193@nixpkgs.nixlore.dev> <404193.patch.a3702099ff31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404193#discussion_r2072721907
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unfloader/package.nix b/pkgs/by-name/un/unfloader/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      UNFLoader is a tool that allows you to upload ROM files, debug applications,
> +      and view and modify your device's memory in real time. It provides an interface
> +      for communication between your PC and the N64 flashcart devices.
> +    '';
> +    homepage = "https://github.com/buu342/N64-UNFLoader";
> +    license = lib.licenses.wtfpl;
> +    maintainers = [ lib.maintainers.mmarsalko ];
> +    platforms = lib.platforms.linux;

There’s a version for darwin too, would you be willing to package it as well?
