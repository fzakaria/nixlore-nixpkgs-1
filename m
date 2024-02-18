From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] normcap: 0.4.4 -> 0.5.4
Date: Sun, 18 Feb 2024 18:59:01 +0000
Message-ID: <275063.c1951414506@nixpkgs.nixlore.dev>
In-Reply-To: <275063@nixpkgs.nixlore.dev>
References: <275063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275063#issuecomment-1951414506
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, so after the re-eval it seems that the `checkPhase` is flaky, since this time around the x86_64-linux version failed instead of aarch64-linux...
