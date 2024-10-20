From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-it-easy: init at 3.09
Date: Sun, 20 Oct 2024 17:51:49 +0000
Message-ID: <349841.c2425151641@nixpkgs.nixlore.dev>
In-Reply-To: <349841@nixpkgs.nixlore.dev>
References: <349841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349841#issuecomment-2425151641
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zi3m5f the `die.desktop` file in `$out` matches the file in [version 3.09](https://github.com/horsicq/DIE-engine/blob/a9be908ffa5dab648710c3c354f33e31d2dd4e18/LINUX/die.desktop). The file in the DIE-engine source however has this line:
https://github.com/horsicq/DIE-engine/blob/a9be908ffa5dab648710c3c354f33e31d2dd4e18/LINUX/die.desktop#L2
which is throwing the error you see
I can add a postInstall step to remove that line from the `die.desktop` file
