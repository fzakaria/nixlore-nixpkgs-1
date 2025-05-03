From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnop: init at 0-unstable-2022-09-04
Date: Sat, 03 May 2025 07:14:03 +0000
Message-ID: <393017.c2848479290@nixpkgs.nixlore.dev>
In-Reply-To: <393017@nixpkgs.nixlore.dev>
References: <393017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393017#issuecomment-2848479290
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor that's cause due to outputs now being split, since nothing would be in the `$out` and the headers will go to `$dev`.

I'd switch back to single output instead of just placing some placeholder into `$out` to get it to compile.
