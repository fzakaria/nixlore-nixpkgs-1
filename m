From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: Enable xev{d,e} on Darwin systems
Date: Fri, 02 Aug 2024 15:24:43 +0000
Message-ID: <328428.c2265641286@nixpkgs.nixlore.dev>
In-Reply-To: <328428@nixpkgs.nixlore.dev>
References: <328428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328428#issuecomment-2265641286
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One drawback of going with `broken` is that Ffmpeg does carry some weight. So Ffmpeg being broken because of a dependency motivates fixing the dependency. I wouldn't've fixed Quirc and Xev{d,e} for Darwin if it weren't for Ffmpeg.

The flipside of that is that it's not quite fair to put the burden of dealing with such breakages on Ffmpeg maintainers.
