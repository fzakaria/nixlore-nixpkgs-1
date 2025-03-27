From: "RdrSeraphim" <RdrSeraphim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpkedit: init at 4.4.2
Date: Thu, 27 Mar 2025 03:14:47 +0000
Message-ID: <391455.c2756437088@nixpkgs.nixlore.dev>
In-Reply-To: <391455@nixpkgs.nixlore.dev>
References: <391455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391455#issuecomment-2756437088
X-GitHub-Login: RdrSeraphim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The produced output does not have a `bin/` directory. You may have to investigate some more.

I've been able to get this going, although with all the Qt dependency the result is some subfolders in bin/ for Qt plugins. I'm not sure if that's acceptable for the ideal package structure but this is the only way the program runs, it seems. Should I look into a different solution or is this fine?
