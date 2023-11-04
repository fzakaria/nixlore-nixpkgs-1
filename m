From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16.compiler-rt: fix FreeBSD build
Date: Sat, 04 Nov 2023 23:47:44 +0000
Message-ID: <265490.c1793582935@nixpkgs.nixlore.dev>
In-Reply-To: <265490@nixpkgs.nixlore.dev>
References: <265490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265490#issuecomment-1793582935
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also encountered this issue with UEFI, I don't know if we should guard with extra conditionals or just make `ln` never fail. Either the file already exists or it doesn't and we copy it from known alternative names.

We only need to assert at the end the existence of those files, right?
