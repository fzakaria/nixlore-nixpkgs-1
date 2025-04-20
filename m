From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qmmp: 2.1.8 -> 2.2.5, move to by-name
Date: Sun, 20 Apr 2025 14:10:53 +0000
Message-ID: <397854.c2817186729@nixpkgs.nixlore.dev>
In-Reply-To: <397854@nixpkgs.nixlore.dev>
References: <397854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397854#issuecomment-2817186729
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * About the `qmmp: 2.1.8 -> 2.2.4 ` commit, can you please separate the non-bump changes into its own git commit?
> 
>     * We can probably avoid rebuilding soxr by using similar tricks as found in `git grep -- "-D.*getDev .*include"`.

Which part? 
I tried, but it didn't work.
