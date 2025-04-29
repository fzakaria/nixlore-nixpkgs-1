From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 2.38.0 -> 2.39.0
Date: Tue, 29 Apr 2025 07:13:49 +0000
Message-ID: <402472.c2837732147@nixpkgs.nixlore.dev>
In-Reply-To: <402472@nixpkgs.nixlore.dev>
References: <402472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402472#issuecomment-2837732147
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth I understand what you are saying. At the same time, it doesn't make it any less stupid.
Why don't we define in another file what the tbb from all-packages.nix is as well. And in that other file it's still not what it means because it's defined in another 2 files both with something different, so anyone that looks at the mold package.nix cannot know what the things in it mean because they are defined to something else somewhere else.
