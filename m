From: "takac" <takac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codefresh: init at 0.87.3
Date: Mon, 25 Mar 2024 21:07:37 +0000
Message-ID: <290861.c2018918071@nixpkgs.nixlore.dev>
In-Reply-To: <290861@nixpkgs.nixlore.dev>
References: <290861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290861#issuecomment-2018918071
X-GitHub-Login: takac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `package.json` and `packageJSON = ./package.json;` was the solution, despite this building fine locally and the default for `mkYarnPackage` having a sensible default.
