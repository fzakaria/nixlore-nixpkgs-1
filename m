From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] python311Packages.clarifai: 9.11.1 -> 10.1.0
Date: Thu, 29 Feb 2024 09:10:20 +0000
Message-ID: <291429.c1970710396@nixpkgs.nixlore.dev>
In-Reply-To: <291429@nixpkgs.nixlore.dev>
References: <291429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291429#issuecomment-1970710396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`arviz` failure is addressed with #292292. `bentoml` and `databases` are already broken. `pbr` doesn't support Python 3.12.
