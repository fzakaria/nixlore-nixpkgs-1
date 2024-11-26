From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/user-groups: add a toggle for user account creation
Date: Tue, 26 Nov 2024 14:30:51 +0000
Message-ID: <358646.c2500954921@nixpkgs.nixlore.dev>
In-Reply-To: <358646@nixpkgs.nixlore.dev>
References: <358646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358646#issuecomment-2500954921
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good thing we decided to test for that, I caught a regression introduced by the `mkIf` that would only appear if the user was disabled (which I had not yet tested for in my configuration)
