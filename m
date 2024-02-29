From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Known `fetchpatch` and `fetchpatch2` issues
Date: Thu, 29 Feb 2024 13:47:17 +0000
Message-ID: <266556.c1971182408@nixpkgs.nixlore.dev>
In-Reply-To: <266556@nixpkgs.nixlore.dev>
References: <266556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266556#issuecomment-1971182408
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also seems to mangle concatenated patches that introduce a new file and later patch it, like https://github.com/Alexays/Waybar/compare/Alexays:e7c7ef6...picnoir:f99f08b.patch.
