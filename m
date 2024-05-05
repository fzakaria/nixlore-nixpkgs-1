From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dillo: 3.0.5-unstable-2021-02-09 -> 3.1.0
Date: Sun, 05 May 2024 07:15:18 +0000
Message-ID: <309188.c2094661866@nixpkgs.nixlore.dev>
In-Reply-To: <309188@nixpkgs.nixlore.dev>
References: <309188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309188#issuecomment-2094661866
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I looked into this a few months ago and reached the same conclusion, here's a note from my wiki:

> add/replace dillo forks
> * dillo → https://github.com/dillo-browser/dillo 
> * dillong → https://github.com/crossbowerbt/dillo-plus

so go ahead with the dillong → dillo-plus pr.

Unfortunately it seems like the dillo-browser fork [did not receive the original authors' blessing to use the same name](https://github.com/dillo-browser/dillo/issues/53), but original dillo is long dead so I feel like switching to this fork is ok.
