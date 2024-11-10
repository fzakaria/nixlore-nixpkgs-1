From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: don't use ffmpeg-full
Date: Sun, 10 Nov 2024 07:18:48 +0000
Message-ID: <354934.c2466619291@nixpkgs.nixlore.dev>
In-Reply-To: <354934@nixpkgs.nixlore.dev>
References: <354934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354934#issuecomment-2466619291
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvidia hardware encoding is the most common way to use OBS. I wasn’t clear on whether our regular FFmpeg package supports it? (It really should, if we can, I think.)
