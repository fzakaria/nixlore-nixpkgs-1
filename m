From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build with ffmpeg-full
Date: Mon, 19 Feb 2024 18:20:44 +0000
Message-ID: <289984.c1952985566@nixpkgs.nixlore.dev>
In-Reply-To: <289984@nixpkgs.nixlore.dev>
References: <289984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289984#issuecomment-1952985566
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way, kio will run the file through a FUSE filesystem instead of passing a direct smb:// URL to mpv, which will be slower, but hopefully not by much?
