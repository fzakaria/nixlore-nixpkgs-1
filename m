From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flet-client-flutter: 0.21.1 -> 0.21.2
Date: Thu, 21 Mar 2024 13:02:53 +0000
Message-ID: <297700.c2012241206@nixpkgs.nixlore.dev>
In-Reply-To: <297700@nixpkgs.nixlore.dev>
References: <297700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297700#issuecomment-2012241206
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two issues that can be solved in follow-ups:
- The pubspec.lock.json is not being updated
- The flet binary on python3Packages.flet can't find the flet python module if you run with `nix run` for example.
