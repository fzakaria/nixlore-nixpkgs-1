From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/filesender: init
Date: Tue, 21 May 2024 20:21:00 +0000
Message-ID: <313473.c2123377870@nixpkgs.nixlore.dev>
In-Reply-To: <313473@nixpkgs.nixlore.dev>
References: <313473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313473#issuecomment-2123377870
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. git checkout master
2. git reset --hard
3. git pull
4. git checkout filesender-packaging-filesender-module
5. git rebase master
6. fix the conflict(s)
7. git push --force-with-lease

If you don't know enough Git, I suggest that you read some tutorials before contributing to a open-source project, it's the first requirement.
