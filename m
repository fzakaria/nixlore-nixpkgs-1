From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aw-qt: build requires setuptools
Date: Wed, 18 Dec 2024 16:31:02 +0000
Message-ID: <366205.c2551775655@nixpkgs.nixlore.dev>
In-Reply-To: <366205@nixpkgs.nixlore.dev>
References: <366205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366205#issuecomment-2551775655
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context: #364735 removed *setuptools* from PyQt6' *propagatedBuildInputs*, and since it is no longer being propagated we need to depend on it.
