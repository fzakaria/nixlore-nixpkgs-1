From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postprocessd: init at 0.3.0
Date: Tue, 10 Sep 2024 09:49:09 +0000
Message-ID: <338795.rc1751636137@nixpkgs.nixlore.dev>
In-Reply-To: <338795.rc1749345195@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev> <338795.rc1749345195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795#discussion_r1751636137
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/megapixels/search-for-postprocessors-in-NixOS-specific-global-location.patch b/pkgs/by-name/me/megapixels/search-for-postprocessors-in-NixOS-specific-global-location.patch
> @@ -0,0 +1,45 @@
> +--- a/src/process_pipeline.c
> ++++ b/src/process_pipeline.c
> +@@ -171,7 +171,7 @@ mp_process_find_all_processors(GtkListStore *store)
> +                         store, &iter, 0, buffer, 1, "(system) postprocess.sh", -1);
> +         }
> + 
> +-        // Check packaged /usr/share/megapixels/postprocess.sh
> ++        // Check packaged /nix/store/hash-megapixels-version/share/megapixels/postprocess.sh

I removed that part of the patch.
