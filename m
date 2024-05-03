From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: Support updating electron-bin with update.py
Date: Fri, 03 May 2024 21:19:13 +0000
Message-ID: <262136.c2093777762@nixpkgs.nixlore.dev>
In-Reply-To: <262136@nixpkgs.nixlore.dev>
References: <262136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262136#issuecomment-2093777762
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved the merge conflict. It was mostly just the outdated info.json.

`--commit` now adds all mentioned CVE numbers found in the release note to the commit message.

Since I am the only electron(-source) maintainer left at the moment, I am going to self-merge this one soon.
