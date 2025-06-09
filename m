From: "scribblemaniac" <scribblemaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pencil2d: ffmpeg dependency missing
Date: Mon, 09 Jun 2025 10:07:28 +0000
Message-ID: <411051.c2955321387@nixpkgs.nixlore.dev>
In-Reply-To: <411051@nixpkgs.nixlore.dev>
References: <411051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411051#issuecomment-2955321387
X-GitHub-Login: scribblemaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this issue is not fixed yet. The metadata all looks good now, but Pencil2D still can't find the ffmpeg binary. Where is it supposed to be located, and how is expected for applications to locate dependencies like this? It does not appear to be in the PATH as I can't run the `ffmpeg` command after installing Pencil2D. I noticed several packages patch "`@ffmpeg@`" into the source. For example: https://github.com/NixOS/nixpkgs/blob/463e2dddc0af1970876b8afb94da8598d096b2f4/pkgs/by-name/yo/you-get/ffmpeg-path.patch#L9-L10

Perhaps something similar is required in this case?
