From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: server can't connect to client
Date: Mon, 07 Jul 2025 05:33:19 +0000
Message-ID: <419876.c3043529366@nixpkgs.nixlore.dev>
In-Reply-To: <419876@nixpkgs.nixlore.dev>
References: <419876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419876#issuecomment-3043529366
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually just figured this out. I forgot I run `nixpkgs-xr`

it runs the absolute latest commit, and at the time, wivrn hadn't released the pre-compiled android/quest binary. I had no idea that nixpkgs-xr had a wivrn package.
