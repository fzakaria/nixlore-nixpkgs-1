From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: appimageTools.wrapType2: make overrideable
Date: Sat, 27 Jun 2026 19:14:02 +0000
Message-ID: <345717.c4820568683@nixpkgs.nixlore.dev>
In-Reply-To: <345717@nixpkgs.nixlore.dev>
References: <345717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345717#issuecomment-4820568683
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i just hit this problem with osu-lazer-bin, i’ll give this a go

the big problem is the desktop entries bc those are usually from .extract call and live in a let binding
