From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 11:52:35 +0000
Message-ID: <300051.rc1545310820@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545300370@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545300370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545310820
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

Yeah fair claim, maybe he responds and gives context (if he wants to be added).
As the source is his personal repo, I assume that he adds himself as maintainer for own packages (which make sense when using some evals that depend on meta.maintainers, or just wanting to fill it completely). I am doing similar on my personal flake.
