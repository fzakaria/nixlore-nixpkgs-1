From: "andrewcrook" <andrewcrook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `environment.etc` cannot accept a directory as `source` with `mode` not equal to `"symlink"`
Date: Sun, 28 May 2023 12:37:25 +0000
Message-ID: <200744.c1566123737@nixpkgs.nixlore.dev>
In-Reply-To: <200744@nixpkgs.nixlore.dev>
References: <200744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200744#issuecomment-1566123737
X-GitHub-Login: andrewcrook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for similar options to home-managers `hm.file` to allow directories to be use as source and target.
And with  feature like

`recursive = true;`
