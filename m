From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildpack: moved to by-name and modernized derivation
Date: Tue, 01 Oct 2024 05:40:49 +0000
Message-ID: <345645.r2339168525@nixpkgs.nixlore.dev>
In-Reply-To: <345645@nixpkgs.nixlore.dev>
References: <345645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345645#pullrequestreview-2339168525
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

Would be a neat to also do as a part of modernization.

```diff
- rev = "v${version}";
+ rev = "refs/tags/v${version}";
