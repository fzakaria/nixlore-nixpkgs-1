From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build with ffmpeg-full
Date: Mon, 19 Feb 2024 18:04:45 +0000
Message-ID: <289984.c1952967810@nixpkgs.nixlore.dev>
In-Reply-To: <289984@nixpkgs.nixlore.dev>
References: <289984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289984#issuecomment-1952967810
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for this PR's goal: MPV has a wrapper anyways right? Would it not be possible to build in a mechanism to supply your desired ffmpeg there? If someone needed smb support in MPV for some odd reason, they'd be able to just select ffmpeg-full themselves.

No, it uses ffmpeg as a library. We could have an mpvFull though.
