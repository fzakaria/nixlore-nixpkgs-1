From: "hansemschnokeloch" <hansemschnokeloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbgate: add desktop entries
Date: Fri, 29 Nov 2024 16:59:25 +0000
Message-ID: <359534.c2508158158@nixpkgs.nixlore.dev>
In-Reply-To: <359534@nixpkgs.nixlore.dev>
References: <359534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359534#issuecomment-2508158158
X-GitHub-Login: hansemschnokeloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--no-sandbox ` is in the .desktop file included in the appimage. I didn't try to find out why.
I had no issue after removing it, even by using a ssh tunnel to connect to a database. So I guess it's fine to remove it.
I'll update the PR
