From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build failure on x86_64-darwin
Date: Mon, 20 Nov 2023 16:25:08 +0000
Message-ID: <268600.c1819390658@nixpkgs.nixlore.dev>
In-Reply-To: <268600@nixpkgs.nixlore.dev>
References: <268600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268600#issuecomment-1819390658
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit uncomfortable with us patching Configure.pl with both `substituteInPlace Configure.pl` and `moarvm-darwin.patch`. Would it be possible to include the changes `substituteInPlace` does in the patch?
