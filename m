From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Elisp updates
Date: Wed, 06 Mar 2024 17:52:10 +0000
Message-ID: <280829.c1981468237@nixpkgs.nixlore.dev>
In-Reply-To: <280829@nixpkgs.nixlore.dev>
References: <280829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280829#issuecomment-1981468237
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the main reason elisp updates do not happen on the stable release (NixOS 23.11) is that they can introduce breaking changes which are [not allowed][1].

[1]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases
