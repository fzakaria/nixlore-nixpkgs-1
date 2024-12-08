From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nbmake: disable unreliable tests
Date: Sun, 08 Dec 2024 15:21:02 +0000
Message-ID: <359867.c2526178829@nixpkgs.nixlore.dev>
In-Reply-To: <359867@nixpkgs.nixlore.dev>
References: <359867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359867#issuecomment-2526178829
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the wrong approach. This is a clear race condition.
