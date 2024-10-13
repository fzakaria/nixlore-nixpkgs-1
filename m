From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpr: 1.10.5 -> 1.11.0
Date: Sun, 13 Oct 2024 20:33:11 +0000
Message-ID: <348271.c2409115593@nixpkgs.nixlore.dev>
In-Reply-To: <348271@nixpkgs.nixlore.dev>
References: <348271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348271#issuecomment-2409115593
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency failures seem to be due to <https://github.com/libcpr/cpr/pull/1104>. Will update the package to build shared or static based on `stdenv.hostPlatform.isStatic`.
