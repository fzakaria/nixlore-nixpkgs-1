From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher: fix build for GCC 14
Date: Sat, 10 May 2025 21:28:00 +0000
Message-ID: <405905.c2869161915@nixpkgs.nixlore.dev>
In-Reply-To: <405905@nixpkgs.nixlore.dev>
References: <405905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405905#issuecomment-2869161915
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure file then gives this error `configure: error: ././getloadavg.c is missing`. Apparently it should be included in libc. The old configure file also checked for this with some tests, but those pass. I'm not sure how to fix that issue
