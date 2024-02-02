From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screen-recorder: unstable-2023-07-10 -> 6.0.6
Date: Fri, 02 Feb 2024 02:18:53 +0000
Message-ID: <275785.c1922669349@nixpkgs.nixlore.dev>
In-Reply-To: <275785@nixpkgs.nixlore.dev>
References: <275785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275785#issuecomment-1922669349
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

avcodec_get_context_defaults3 from ffmpeg is deprecated，I'm not sure how the crash is triggered, but deepin-screen-recorder also works without ffmpeg
