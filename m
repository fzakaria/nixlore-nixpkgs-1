From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: reference 32-bit binaries only if multiArch
Date: Sun, 07 Apr 2024 16:58:23 +0000
Message-ID: <302172.c2041529807@nixpkgs.nixlore.dev>
In-Reply-To: <302172@nixpkgs.nixlore.dev>
References: <302172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302172#issuecomment-2041529807
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I liked it better before. The wrapper should contain the user-visible args. The partially recursive definition is also a bit weird.

Speaking of user-visible, the arg should be documented.
