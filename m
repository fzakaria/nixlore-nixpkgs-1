From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.38.0 -> 2.39.0
Date: Sat, 17 May 2025 06:46:22 +0000
Message-ID: <402472.c2888148946@nixpkgs.nixlore.dev>
In-Reply-To: <402472@nixpkgs.nixlore.dev>
References: <402472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402472#issuecomment-2888148946
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it's the switch to `tbb_2022_0` that broke mold on darwin, not the mold upgrade itself. It still works with the old `tbb`. I also tried upgrading tbb to `2022.1.0` and that didn't solve the issue. But it's the same version homebrew uses, so it's probably something wrong with either how we package `tbb_2022_0`, or the wider darwin stdenv.
