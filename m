From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_{9,8}: fix build
Date: Mon, 29 Jan 2024 06:42:46 +0000
Message-ID: <284481.c1914057971@nixpkgs.nixlore.dev>
In-Reply-To: <284481@nixpkgs.nixlore.dev>
References: <284481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284481#issuecomment-1914057971
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have never been using `pkgs/by-name` for gnuradio, so it should be a bug of the workflow. Even if we were going to migrate to `pkgs/by-name`, it should be in another PR. I guess we should just ignore the check.
