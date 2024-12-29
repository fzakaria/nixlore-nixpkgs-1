From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: pin ffmpeg to 4.x to fix VAAPI
Date: Sun, 29 Dec 2024 12:55:06 +0000
Message-ID: <367290.c2564716254@nixpkgs.nixlore.dev>
In-Reply-To: <367290@nixpkgs.nixlore.dev>
References: <367290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367290#issuecomment-2564716254
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one Fedora ships can't do hardware acceleration with VAAPI per the forum thread linked above; their advice is to use the flatpak that embeds ffmpeg 4.
