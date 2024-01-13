From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-ffmpeg fails to build: Unknown option "--enable-libaribcaption".
Date: Sat, 13 Jan 2024 14:38:08 +0000
Message-ID: <280645.c1890475362@nixpkgs.nixlore.dev>
In-Reply-To: <280645@nixpkgs.nixlore.dev>
References: <280645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280645#issuecomment-1890475362
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu sadly my fix doesn't seem to work. I'm not sure why but I think we'll need to override withAribcaption in jellyfin-ffmpeg.
