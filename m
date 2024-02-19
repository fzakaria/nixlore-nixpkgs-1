From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build with ffmpeg-full
Date: Mon, 19 Feb 2024 16:56:00 +0000
Message-ID: <289984.c1952877443@nixpkgs.nixlore.dev>
In-Reply-To: <289984@nixpkgs.nixlore.dev>
References: <289984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289984#issuecomment-1952877443
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary feature that's missing is Samba support. I'm not sure if enabling it in ffmpeg(-not-full) will work because Samba is GPLv3 poison.
