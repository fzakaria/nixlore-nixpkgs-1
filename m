From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.miasm: init at 0.1.5-unstable-2024-04-28
Date: Sat, 11 May 2024 17:53:03 +0000
Message-ID: <310791.r2051239899@nixpkgs.nixlore.dev>
In-Reply-To: <310791@nixpkgs.nixlore.dev>
References: <310791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310791#pullrequestreview-2051239899
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has a tag for [0.1.5](https://github.com/cea-sec/miasm/releases/tag/v0.1.5).

One soon to become issue is that upstream still depends on `distutils` which will be removed with Python 3.12.
