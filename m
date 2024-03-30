From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdhcoapp: init at 2.0.19
Date: Sat, 30 Mar 2024 11:41:37 +0000
Message-ID: <300051.rc1545304945@nixpkgs.nixlore.dev>
In-Reply-To: <300051.rc1545300370@nixpkgs.nixlore.dev>
References: <300051@nixpkgs.nixlore.dev> <300051.rc1545300370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300051#discussion_r1545304945
X-GitHub-Login: HannesGitH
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

you are right, my thought was that this code was mainly his contribution and he added himself as maintainer in the code he provided i did not deem it fair to remove him, but as he explicity wished to not maintain this package you are totally right in removing him from the maintainers list
