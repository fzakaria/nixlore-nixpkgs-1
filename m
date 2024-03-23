From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] single-file-cli: init at 1.1.49
Date: Sat, 23 Mar 2024 23:47:52 +0000
Message-ID: <283878.c2016633901@nixpkgs.nixlore.dev>
In-Reply-To: <283878@nixpkgs.nixlore.dev>
References: <283878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283878#issuecomment-2016633901
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh. I've seen a similar error a few times as well, I'm guessing it's some kind of race condition in setting up the example Python web server, but that's the best idea I had for a simple localhost-only web server to make a request to.

Just adding a `sleep 1` seems pretty cludgy, but is seen elsewhere in nixpkgs so maybe I'll try that.
