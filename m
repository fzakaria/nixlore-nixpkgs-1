From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trafficserver: 9.2.5 -> 9.2.6
Date: Thu, 14 Nov 2024 16:12:01 +0000
Message-ID: <355733.c2476827596@nixpkgs.nixlore.dev>
In-Reply-To: <355733@nixpkgs.nixlore.dev>
References: <355733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355733#issuecomment-2476827596
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also removed an unneeded instance of `substituteInPlace` as well as replacing `--replace` with `--replace-fail` to catch these in the future
