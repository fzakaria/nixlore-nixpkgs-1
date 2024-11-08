From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manga-ocr: 0.1.12 -> 0.1.13
Date: Fri, 08 Nov 2024 17:51:10 +0000
Message-ID: <350050.c2465427853@nixpkgs.nixlore.dev>
In-Reply-To: <350050@nixpkgs.nixlore.dev>
References: <350050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350050#issuecomment-2465427853
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why is that ? It's a python application here, if it makes any difference

It is both a library and an application (judging by the readme). In that case the module should stay in python-modules, but you can add a wrapper in pkgs/by-name.
