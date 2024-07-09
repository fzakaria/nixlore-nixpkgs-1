From: "Daniel-McLarty" <Daniel-McLarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fprintd: 1.94.2 -> 1.94.3, python312Packages.pypamtest 1.1.3 -> 1.1.5, fix build issues
Date: Tue, 09 Jul 2024 12:15:09 +0000
Message-ID: <325196.c2217489326@nixpkgs.nixlore.dev>
In-Reply-To: <325196@nixpkgs.nixlore.dev>
References: <325196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325196#issuecomment-2217489326
X-GitHub-Login: Daniel-McLarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador I am just going to keep my flake.lock from when the system worked and not update till I know the hydra fixed itself. Unrelated, but how is it that major breaking build things get past the hydra anyways? Doesn't it have to build the system and have it work BEFORE it yells out "known good" to all the users?
