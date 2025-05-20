From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radarr: build from source
Date: Tue, 20 May 2025 15:55:35 +0000
Message-ID: <384974.c2895017143@nixpkgs.nixlore.dev>
In-Reply-To: <384974@nixpkgs.nixlore.dev>
References: <384974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384974#issuecomment-2895017143
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK it's general nixpkgs policy to always build from source when possible, even if that compromises official support, so I'm personally in favour of this PR. But if I've misunderstood that policy then I'm happy to be corrected. Regarding the bundled `ffprobe`, I can imagine there might be version compatibility constraints, but I can't find a repo for it, nor evidence that it is a fork or compiled with unusual options, so I'd expect that the nixpkgs `ffmpeg` version of `ffprobe` would generally be fine, again at the potential expense of upstream support.
