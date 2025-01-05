From: "elratt0r" <elratt0r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] cockpit: 328 -> 331
Date: Sun, 05 Jan 2025 19:13:07 +0000
Message-ID: <369266.r2530949664@nixpkgs.nixlore.dev>
In-Reply-To: <369266@nixpkgs.nixlore.dev>
References: <369266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369266#pullrequestreview-2530949664
X-GitHub-Login: elratt0r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing all the services and sockets let to missing the extra port cfg in L161
