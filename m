From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lack of QA for changes to `maintainers/maintainer-list.nix`
Date: Tue, 19 Dec 2023 17:01:26 +0000
Message-ID: <275410.c1863150306@nixpkgs.nixlore.dev>
In-Reply-To: <275410@nixpkgs.nixlore.dev>
References: <275410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275410#issuecomment-1863150306
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the default mechanisms for maintainers who get pinged on file changes won't work well here. Most commits are probably contributors adding themselves to the file. If we assume that the TOFU model works for these, only exceptional commits would have to be checked manually, thereby reducing the workload. But this would require a smarter `ofborg`...
