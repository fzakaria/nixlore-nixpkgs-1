From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: Enable xev{d,e} on Darwin systems
Date: Fri, 02 Aug 2024 16:37:05 +0000
Message-ID: <328428.c2265765067@nixpkgs.nixlore.dev>
In-Reply-To: <328428@nixpkgs.nixlore.dev>
References: <328428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328428#issuecomment-2265765067
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, but do you want to add `.broken` conditionals to every single package FFmpeg uses…? Then we never really know or explicitly state what condition our FFmpeg package is in. The assumption should be that dependencies we‘ve chosen for a given variant are present, and if they break that should be handled exceptionally.
