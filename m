From: "charlie-collard" <charlie-collard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ncdu on aarch64-darwin on nixos release branch
Date: Fri, 23 Feb 2024 09:58:46 +0000
Message-ID: <290512.c1961034069@nixpkgs.nixlore.dev>
In-Reply-To: <290512@nixpkgs.nixlore.dev>
References: <290512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290512#issuecomment-1961034069
X-GitHub-Login: charlie-collard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a bisect on the nixos-23.11 branch and it identified [this commit as causing the failure](https://github.com/NixOS/nixpkgs/commit/1d8c2f118c356995b8b171c8729f8592297a3319).
