From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.47.6 -> 0.48.0
Date: Sat, 28 Dec 2024 04:05:02 +0000
Message-ID: <368713.c2564163783@nixpkgs.nixlore.dev>
In-Reply-To: <368713@nixpkgs.nixlore.dev>
References: <368713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368713#issuecomment-2564163783
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



As far as I know, this upstream change `NO_PROXY` was originally provided for [non-Nix environments](https://github.com/dprint/dprint/issues/950#issue-2743866874). However, adding it does not pose a problem for existing features even runs on Nix.
