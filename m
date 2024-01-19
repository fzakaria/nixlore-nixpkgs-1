From: "dietmarw" <dietmarw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsync: init at 20231221-25f7773
Date: Fri, 19 Jan 2024 07:37:50 +0000
Message-ID: <281814.rc1458504542@nixpkgs.nixlore.dev>
In-Reply-To: <281814.rc1457871830@nixpkgs.nixlore.dev>
References: <281814@nixpkgs.nixlore.dev> <281814.rc1457871830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281814#discussion_r1458504542
X-GitHub-Login: dietmarw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/bsync/default.nix b/pkgs/applications/networking/sync/bsync/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/dooblem/bsync";
> +    description = "Bidirectional Synchronization using Rsync";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers;  [ "dietmarw" ];
> +    platforms = with lib.platforms; linux ++ darwin;
> +  };
> +

Removed in 71dc388339b95a26e4d64745fd77287999fd9dc1
