From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: pass --checkout when fetching submodules
Date: Sun, 06 Apr 2025 04:05:18 +0000
Message-ID: <286228.c2781207802@nixpkgs.nixlore.dev>
In-Reply-To: <286228@nixpkgs.nixlore.dev>
References: <286228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286228#issuecomment-2781207802
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@opna2608 no issues I know of. The main concern I have with this change is a potential invalidation of FOD hashes if we start fetching more submodules than we did before (even if existing packages were building without them).
