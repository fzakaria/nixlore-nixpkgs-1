From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sparodic Hang from nscd.
Date: Wed, 30 Apr 2025 11:46:48 +0000
Message-ID: <402693.c2841718915@nixpkgs.nixlore.dev>
In-Reply-To: <402693@nixpkgs.nixlore.dev>
References: <402693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402693#issuecomment-2841718915
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems that there are two mostly independent issues:

1. One of the NSS modules hangs in some network conditions.
2. nsncd workers can get stuck when the modules hang.

I'll file an upstream issue for 2. But it would also be nice to track down 1.
