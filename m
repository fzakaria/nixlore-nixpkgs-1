From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 4.9.1 -> 4.19.2, gradio-client: 0.7.3 -> 0.10.1
Date: Sat, 02 Mar 2024 18:42:55 +0000
Message-ID: <292195.c1974875471@nixpkgs.nixlore.dev>
In-Reply-To: <292195@nixpkgs.nixlore.dev>
References: <292195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292195#issuecomment-1974875471
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. following a bit of digging I'm not sure how practical it is to introduce a `gradio_4` into 23.11 - it depends on pydantic 2.x and the resulting other packages that would need bumped versions might make an environment that used `gradio_4` incompatible with half the rest of pythonpackages.
