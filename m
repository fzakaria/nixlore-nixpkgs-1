From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sstp: server certificate verification fails
Date: Sun, 06 Apr 2025 10:20:10 +0000
Message-ID: <395206.c2781349000@nixpkgs.nixlore.dev>
In-Reply-To: <395206@nixpkgs.nixlore.dev>
References: <395206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395206#issuecomment-2781349000
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you say so? There is clearly at least *one* thing we can do, which is to patch the package, but I would first like to see an analysis of what sstpc is doing (wrong?) or what nixpkgs is doing that makes sstpc not work out of the box on NixOS.
