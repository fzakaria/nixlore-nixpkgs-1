From: "b-fein" <b-fein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: fix typo in darwin build steps
Date: Wed, 18 Dec 2024 05:04:24 +0000
Message-ID: <348045.c2550346217@nixpkgs.nixlore.dev>
In-Reply-To: <348045@nixpkgs.nixlore.dev>
References: <348045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348045#issuecomment-2550346217
X-GitHub-Login: b-fein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I have little experience with QT and definitely none whatsoever with how Nixpkgs does QT-library-stuff internally, I do not think this PR is the right place to debug this further.
I changed the commit message to reflect that only the typo is fixed. Since the overall build on Darwin is stil broken, I opened issue #366069 for further discussion regarding the QT problem.

With this: can we merge this PR?

(If I can help to test a Darwin build of sioyek in the future, feel free to ping me.)
