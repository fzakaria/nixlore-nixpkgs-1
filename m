From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_29-bin: mark as insecure because it's EOL, electron-source.electron_29: remove as it's EOL
Date: Tue, 27 Aug 2024 11:44:55 +0000
Message-ID: <335850.c2312337178@nixpkgs.nixlore.dev>
In-Reply-To: <335850@nixpkgs.nixlore.dev>
References: <335850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335850#issuecomment-2312337178
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing no maintainers responded, I'll pick up `kuro` and *maybe* `teams-for-linux`. 

Kuro seems to work with electron_30 just fine (despite upstream still providing electron 22, may be a problem in the future). teams-for-linux needs testing.

This should not be considered a blocker though, as I might need a day to create the PRs.
