From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clex: 4.6.patch10 -> 4.7
Date: Fri, 01 Dec 2023 03:49:58 +0000
Message-ID: <270785.r1758949330@nixpkgs.nixlore.dev>
In-Reply-To: <270785@nixpkgs.nixlore.dev>
References: <270785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270785#pullrequestreview-1758949330
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diffed the new and old and new tarballs. changes just replace references to the old website to github page, there is a fix for macos in a header, and some minor modifications to config scripts.

Result of `nixpkgs-review pr 270785` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- clex
