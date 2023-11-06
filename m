From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXLive commands make4ht, tex4ebook fail to process images
Date: Mon, 06 Nov 2023 19:14:03 +0000
Message-ID: <265880.c1796052726@nixpkgs.nixlore.dev>
In-Reply-To: <265880@nixpkgs.nixlore.dev>
References: <265880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265880#issuecomment-1796052726
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install TeXLive / which version of TeXLive do you have installed?

It looks like you have 2 commands missing: `rungs` and `tidy`. I ran the same commands (on your test file) and only got the second error which was easily fixed for me by installing the [html-tidy](https://search.nixos.org/packages?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=tidy) package from the repos (seems to be an optional dependency, so not part of TeXLive per se).

`rungs` seems to be part of all the current unstable TeXLive packages, but none of the 23.05 TeXLive packages.
