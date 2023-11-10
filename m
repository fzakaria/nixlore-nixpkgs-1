From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fcitx5: 5.1.1 -> 5.1.5
Date: Fri, 10 Nov 2023 11:41:54 +0000
Message-ID: <265589.c1805591277@nixpkgs.nixlore.dev>
In-Reply-To: <265589@nixpkgs.nixlore.dev>
References: <265589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265589#issuecomment-1805591277
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a note: I tested 5.1.4 several days (and also 5.1.5), and found that telegram (and probably other QT6 programs) suffers a lot of freezing when typing quickly with fcitx5 under swaywm. The author of fcitx5 blames QT for the issue [QTBUG-118650](https://bugreports.qt.io/browse/QTBUG-118650).
My own experience is that the bug appears on 5.1.4 or 5.1.5 much more frequently than 5.1.1 such that fcitx5 is almost unusable under QT6 programs.
