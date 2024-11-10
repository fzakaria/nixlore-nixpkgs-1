From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 09:17:01 +0000
Message-ID: <354936.c2466654518@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466654518
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have now explicitly enabled all the features @nyanmisaka listed, even if they're already enabled in our regular ffmpeg.
> 
> Is there an authoritative source for these flags that is version controlled somewhere so that we can track additions?

https://github.com/jellyfin/jellyfin-ffmpeg/blob/jellyfin/debian/rules
