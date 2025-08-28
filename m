From: "leguteape" <leguteape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flif: init at 0.4; wuimg: init at 1.3
Date: Thu, 28 Aug 2025 14:07:18 +0000
Message-ID: <412656.c3233649609@nixpkgs.nixlore.dev>
In-Reply-To: <412656@nixpkgs.nixlore.dev>
References: <412656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412656#issuecomment-3233649609
X-GitHub-Login: leguteape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using this program as an overlay for maybe over a month now and it has been working well so far. I've actually never had it core dump on my setup. I also tried running it out of the `nixpkgs-review` shell just now and that seems to work just fine too.

While I'm not the developer of the program, if I had to hazard a guess based on the error you got, maybe its the windowing system that you're using? Are you using X per-chance? If so, the `withX11` option needs to be set to include the necessary libraries.
