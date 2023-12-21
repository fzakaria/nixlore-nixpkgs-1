From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] obs-studio: 29.1.3 -> 30.0.2
Date: Thu, 21 Dec 2023 02:27:00 +0000
Message-ID: <275544.c1865387672@nixpkgs.nixlore.dev>
In-Reply-To: <275544@nixpkgs.nixlore.dev>
References: <275544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275544#issuecomment-1865387672
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a shame though that the package init also targets staging since strictly speaking only the ffmpeg change would require that.

Yeah. I wonder if it would be worth making a third PR just to add `libvpl` that'd get merged before both of the current ones? Could ask how the people active on the other PR feel about that.

> I haven't had Intel hardware for a while so I can't really say if temporarily disabling the QuickSync OBS plugin (obs-qsv11) via `-DENABLE_QSV11=OFF` would work for most users. Then we could drop the dependency on `libvpl` for now. My guess would be that encoding on Intel hardware via VAAPI would still be available in OBS in that case but I can't test.

I have access to an i7-1185G7 and an i7-6700K, so I could help with testing if we wanted to go that route.
