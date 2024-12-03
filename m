From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flent: fix build
Date: Tue, 03 Dec 2024 22:23:19 +0000
Message-ID: <351169.c2515672752@nixpkgs.nixlore.dev>
In-Reply-To: <351169@nixpkgs.nixlore.dev>
References: <351169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351169#issuecomment-2515672752
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not for the life of me figure out how to get past the test failures thanks for doing this! I've got a tiny follow up PR that I'm going to open up now to drop xvfb-run all together and just use unittestChechHook!
