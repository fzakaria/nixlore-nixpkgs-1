From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: drop references to gtk2; pinentry-*: build dependent variant with an override instead of choosing the output
Date: Mon, 15 Jan 2024 16:35:21 +0000
Message-ID: <277221.c1892485664@nixpkgs.nixlore.dev>
In-Reply-To: <277221@nixpkgs.nixlore.dev>
References: <277221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277221#issuecomment-1892485664
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the useful changes here have been carried over to #133542. Since this PR effectively breaks pinentry's fallback feature, we'll continue in the other PR.
