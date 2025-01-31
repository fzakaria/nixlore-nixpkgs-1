From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Fri, 31 Jan 2025 18:43:26 +0000
Message-ID: <374944.c2628063140@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2628063140
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw i tested this PR on darwin, i am using https://github.com/hraban/mac-app-util, and it crashes during rebuild:
>
> ```
> Unhandled SIMPLE-ERROR in thread #<SB-THREAD:THREAD tid=259 "main thread" RUNNING
>                                     {7004B60143}>:
>   Path /nix/store/vs0yyzb9arqhr1ark9ilmgyhaax3y6h5-cursor-0.45.6/Applications/Cursor.app/ does not appear to be a Mac app (missing Info.plist)
> ```
It appears to be an issue with the upstream build. (I also ran the update script to check 0.45.7.) $BADWORD!

I just checked their downloads and the Mac version is downloading 0.45.5, so I suspect they also know these builds are broken. Note: they're now downloading an "installer" that downloads the app; I wonder what it's doing.
