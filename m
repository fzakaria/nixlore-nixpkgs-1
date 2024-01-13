From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-ffmpeg fails to build: Unknown option "--enable-libaribcaption".
Date: Sat, 13 Jan 2024 11:08:47 +0000
Message-ID: <280645.c1890419866@nixpkgs.nixlore.dev>
In-Reply-To: <280645@nixpkgs.nixlore.dev>
References: <280645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280645#issuecomment-1890419866
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arthsmn that should do it. Should also be possible to send that to master as it should mean no rebuild for most other things.

Yeah I think it's better than having more stuff on the jellyfin-ffmpeg side. Also, this will fix it for any weird override.
