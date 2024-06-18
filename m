From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] segger-jlink: 796b -> 796k, segger-jlink-headless: init, plus misc changes
Date: Tue, 18 Jun 2024 12:25:10 +0000
Message-ID: <319342.c2175975972@nixpkgs.nixlore.dev>
In-Reply-To: <319342@nixpkgs.nixlore.dev>
References: <319342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319342#issuecomment-2175975972
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `nrfconnect` work with the new `segger-jlink-headless` as a dependency?

I'm not entirely sure tbh, but I think so. It's a suite of tools made for the nordicsemi boards, and while they need jlink to probe the devkits, it would be weird if they embedded usage of segger's gui tools within their own.
