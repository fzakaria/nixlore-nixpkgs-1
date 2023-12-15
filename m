From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.8
Date: Fri, 15 Dec 2023 15:02:19 +0000
Message-ID: <270020.c1858022305@nixpkgs.nixlore.dev>
In-Reply-To: <270020@nixpkgs.nixlore.dev>
References: <270020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270020#issuecomment-1858022305
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> 2023/12/15 15:50:50 cmd.go:74: Starting command: /nix/store/wzq45iqr7xh0n902ndqzvcrviyckm2yl-wine-8.0.2/bin/wine /home/xceptional/.local/share/vinegar/prefix/vinegar/versions/version-48a28da848b7420d/RobloxPlayerBeta.exe roblox-player:1+launchmode:play+gameinfo:2ND-vwWq9nhAvcuYqck_TRNw-8Qn0lDHf4x63B7gT8FvwHPfU0OTFIS0Zyzx6Hfo8Jnxt6Ln1t-SwDON6Ue6lCvnueC1rqAx1va7Kv3A59Qyy7Cr4EjwUfhtY0HAEQqQ1Pg9fGvppNG0aKKtC_mmNJZvDVn4ZCB0sf4KlPPh_t2PcCoYZUez3mOod4aolkUVQrrWVA3D0um46rP7XGj7F-zPX1BGiOaaSCR1gC14FcU+launchtime:1702651849234+placelauncherurl:https%3A%2F%2Fassetgame.roblox.com%2Fgame%2FPlaceLauncher.ashx%3Frequest%3DRequestGame%26browserTrackerId%3D208303447692%26placeId%3D2753915549%26isPlayTogetherGame%3Dfalse%26joinAttemptId%3D3d2def6b-4df8-442e-b291-a1e746a3147a%26joinAttemptOrigin%3DPlayButton+browsertrackerid:208303447692+robloxLocale:en_us+gameLocale:en_us+channel:
> 0084:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
> 0084:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
> 0084:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
> 0084:fixme:hid:handle_IRP_MN_QUERY_ID Unhandled type 00000005
> 2023/12/15 15:50:51 prefix.go:34: Killing wineprefix
> 2023/12/15 15:50:51 cmd.go:74: Starting command: /nix/store/wzq45iqr7xh0n902ndqzvcrviyckm2yl-wine-8.0.2/bin/wineserver -k
> 2023/12/15 15:50:51 vinegar.go:177: roblox process: exit status 1
> ```
> 
> Something is perhaps wrong?

https://github.com/NixOS/nixpkgs/pull/273810
