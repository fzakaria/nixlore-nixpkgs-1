From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sbcl: 2.5.2 -> 2.5.4
Date: Wed, 30 Apr 2025 09:32:50 +0000
Message-ID: <394767.c2841378712@nixpkgs.nixlore.dev>
In-Reply-To: <394767@nixpkgs.nixlore.dev>
References: <394767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394767#issuecomment-2841378712
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for programming language implementations and base libraries it is not too rare in Nixpkgs to have a rollback version, and from time to time (see: StumpWM) we do pin an older version in Nixpkgs proper for some packages.

Although in principle we can switch to a single version and introduce pinned older versions when explicitly necessary.
