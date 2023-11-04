From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: fix build failing due to pyside2 requiring python <3.11
Date: Sat, 04 Nov 2023 12:00:54 +0000
Message-ID: <263547.c1793424314@nixpkgs.nixlore.dev>
In-Reply-To: <263547@nixpkgs.nixlore.dev>
References: <263547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263547#issuecomment-1793424314
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@irealis Thank you for your contribution! It looks like this might be incidentally fixed by that other PR given pyside2 was just erroneously (ish) limited to Python<=3.10

Do you think you could test and see if renderdoc works on master now for you too since #263599 was merged?
