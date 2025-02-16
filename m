From: "TrueDoctor" <TrueDoctor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jay: replace libxkbcommon by xkeyboard_config
Date: Sun, 16 Feb 2025 23:50:39 +0000
Message-ID: <382635.c2661683997@nixpkgs.nixlore.dev>
In-Reply-To: <382635@nixpkgs.nixlore.dev>
References: <382635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382635#issuecomment-2661683997
X-GitHub-Login: TrueDoctor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 
I did just test the changes and this does fix the problem.
(To check I built the package and then executed `result/bin/jay run`. With the current version in nixpkgs none of the keybinds work, with this pr, you can close the compositor with `Alt+q`)
