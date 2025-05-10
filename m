From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libapparmor (`armv7l` cross)
Date: Sat, 10 May 2025 06:18:30 +0000
Message-ID: <405780.c2868470517@nixpkgs.nixlore.dev>
In-Reply-To: <405780@nixpkgs.nixlore.dev>
References: <405780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405780#issuecomment-2868470517
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report! I was able to build gnu64 cross and aarch64 cross perfectly fine and missed this. Time to investigate how armv7 differs from aarch64 in terms of supported libraries.
