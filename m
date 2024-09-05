From: "xd50more" <xd50more@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Svg support dolphin
Date: Thu, 05 Sep 2024 15:11:25 +0000
Message-ID: <339825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339825
X-GitHub-Login: xd50more
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty much no icon themes worked for me. Even breeze did not work. In my opinion it is not obvious that qtsvg needs to be installed separately simply to have normal icon function. I had to waste a lot of time in order to realize i was simply missing a dependency. And no info about it anywhere.

fix: qtsvg should be added to dolphin buildinputs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339825
