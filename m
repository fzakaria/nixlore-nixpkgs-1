From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerd: 1.7.16 -> 1.7.18
Date: Sun, 23 Jun 2024 10:11:52 +0000
Message-ID: <312356.c2184931564@nixpkgs.nixlore.dev>
In-Reply-To: <312356@nixpkgs.nixlore.dev>
References: <312356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312356#issuecomment-2184931564
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 - I guess that the `devcontainer` build was not working due to a kernel issse and it should prob be fixed when kernel 6.9.3 is used; I believe it has the same root cause as #314713.
