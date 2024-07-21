From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clingo: init
Date: Sun, 21 Jul 2024 15:59:19 +0000
Message-ID: <327955.c2241696691@nixpkgs.nixlore.dev>
In-Reply-To: <327955@nixpkgs.nixlore.dev>
References: <327955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327955#issuecomment-2241696691
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup. Had a brainfart and for some reason thought "wait, wouldn't using the package names as the function inputs result in the python 2 versions of the packages being used?" Not sure why I thought that, especially since I created the python brainflow package and know that's not the case. Regardless, those issues are fixed.
