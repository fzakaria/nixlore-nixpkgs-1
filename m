From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-open-api: init at 0.7.0
Date: Mon, 17 Mar 2025 07:02:55 +0000
Message-ID: <390504.c2728396048@nixpkgs.nixlore.dev>
In-Reply-To: <390504@nixpkgs.nixlore.dev>
References: <390504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390504#issuecomment-2728396048
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes there are regressions both already existing and some potential which might delay merge of this PR.

I think it would be better to introduce this new package using buildNpmPackage.
