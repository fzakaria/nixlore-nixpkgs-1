From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mold 2.39 segfault on darwin
Date: Fri, 16 May 2025 21:13:50 +0000
Message-ID: <407674.c2887687379@nixpkgs.nixlore.dev>
In-Reply-To: <407674@nixpkgs.nixlore.dev>
References: <407674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407674#issuecomment-2887687379
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, downgrading `tbb_2022_0` to `tbb_2021_11` fixes the issue for me.
