From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Sat, 12 Oct 2024 22:03:20 +0000
Message-ID: <348010.c2408712105@nixpkgs.nixlore.dev>
In-Reply-To: <348010@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#issuecomment-2408712105
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the question is whether that’s intended as a public API or not. If it is, then I agree that we should consider simply having encodings of the relevant strings in `stdenv`, that could be used by the deterministic `uname` thing as well as by derivations like this. Anyway, going to merge this for now, but it would be great to follow up with the Git maintainers. Thanks!
