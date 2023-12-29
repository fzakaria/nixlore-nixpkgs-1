From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2023.11.6 -> 2023.12.5
Date: Fri, 29 Dec 2023 10:30:27 +0000
Message-ID: <277425.c1871931668@nixpkgs.nixlore.dev>
In-Reply-To: <277425@nixpkgs.nixlore.dev>
References: <277425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277425#issuecomment-1871931668
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but please order it right after the order `--prefix`. Then we can backport everything up to 2023.12.5 and that change.
