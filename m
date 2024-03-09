From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyspersecond: init at 8.9
Date: Sat, 09 Mar 2024 00:43:11 +0000
Message-ID: <281495.c1986613314@nixpkgs.nixlore.dev>
In-Reply-To: <281495@nixpkgs.nixlore.dev>
References: <281495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281495#issuecomment-1986613314
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the color config interface, there is a checkbox saying "enable custom colors". You need check that on.

I'm using a dark theme, so most of the UI is pretty unintelligible, because of this that toggle button wasn't even visible to me.

I tried it out, and it wasn't working properly yet. However after debugging with `J2D_TRACE_LEVEL=4` I figured out that `libGL` just wasn't able to be found, so I added it to `libPath`. It now seems to work OK
