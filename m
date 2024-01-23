From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-upnext: init at 1.1
Date: Tue, 23 Jan 2024 23:31:05 +0000
Message-ID: <283286.c1907088605@nixpkgs.nixlore.dev>
In-Reply-To: <283286@nixpkgs.nixlore.dev>
References: <283286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283286#issuecomment-1907088605
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made the substituteInPlace use lib.getExe for curl.
