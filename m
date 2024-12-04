From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: fix MIDI input
Date: Wed, 04 Dec 2024 19:20:04 +0000
Message-ID: <361845.c2518359766@nixpkgs.nixlore.dev>
In-Reply-To: <361845@nixpkgs.nixlore.dev>
References: <361845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361845#issuecomment-2518359766
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this. For some reason, I put an outdated version of that file in my PR, very sorry for that. Actually, it should just work if you replace `--bind / /` with `--dev-bind / /` in the original code. Though I don't have a strong opinion if a separate bind for `/dev` is better.
