From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfarer: init at 1.2.4
Date: Fri, 12 Apr 2024 18:58:55 +0000
Message-ID: <302772.c2052338552@nixpkgs.nixlore.dev>
In-Reply-To: <302772@nixpkgs.nixlore.dev>
References: <302772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302772#issuecomment-2052338552
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `pipewire` to `buildInputs` and that fixed it for me. I wonder why I didn't get any warning during `configurePhase`.
