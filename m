From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 11:33:03 +0000
Message-ID: <300051.rc1545300370@nixpkgs.nixlore.dev>
In-Reply-To: <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.patch.65380e038b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545300370
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vd/vdhcoapp/package.nix b/pkgs/by-name/vd/vdhcoapp/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Companion application for the Video DownloadHelper browser add-on";
> +    homepage = "https://www.downloadhelper.net/";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ wolfangaukang hannesgith ];

If i understood @wolfangaukang correctly [he is not willing to maintain that package in nixpkgs](https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-2024201311), so i assume that listing here as maintainer is a false claim, isnt it?
