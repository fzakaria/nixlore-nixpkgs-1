From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 13:04:46 +0000
Message-ID: <273740.r1779568594@nixpkgs.nixlore.dev>
In-Reply-To: <273740@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#pullrequestreview-1779568594
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the below comments, if we'll settle down upon such a wrapper, maybe the `--web-bundle` option could allow us to stick to a specific bundle version which includes a biblatex version that supports our `biber` version we force here. Using this option needs testing though, and perhaps even documentation in the `meta.longDescription`.
