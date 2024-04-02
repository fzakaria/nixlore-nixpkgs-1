From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coppwr: init at 1.5.1
Date: Tue, 02 Apr 2024 10:24:30 +0000
Message-ID: <300649.c2031629525@nixpkgs.nixlore.dev>
In-Reply-To: <300649@nixpkgs.nixlore.dev>
References: <300649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300649#issuecomment-2031629525
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid commit spam, generally you want to amend existing commits with changes rather than create new commits. So in this case you could either use git rebase to move the commits you want to change to the front, then change them. Or perhaps the easier option is to just squash the last 3 commits into 1 with commit message: "coppwr: init at 1.5.1".
