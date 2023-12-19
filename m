From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix darwin build
Date: Tue, 19 Dec 2023 10:46:54 +0000
Message-ID: <275377.c1862529715@nixpkgs.nixlore.dev>
In-Reply-To: <275377@nixpkgs.nixlore.dev>
References: <275377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275377#issuecomment-1862529715
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and actually if this builds we can probably remove the postPatch because a recent change here broke the substitute so it would mean it's not necessary anymore

https://github.com/denoland/deno/commit/393abed3873d83019feb5bcebb10a6929133862a
