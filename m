From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hopengpg-tools: Unmark broken
Date: Tue, 19 Dec 2023 21:49:07 +0000
Message-ID: <275414.c1863519805@nixpkgs.nixlore.dev>
In-Reply-To: <275414@nixpkgs.nixlore.dev>
References: <275414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275414#issuecomment-1863519805
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, boy. My system is also on flakes. That’s not the issue. The problem is that you have an incompatible locale setup. That’s annoying and our script should be more robust, but I currently don’t know how to fix it.

Ack.

> You may just remove the entry from the broken.yaml and I can run the script for you after merging the PR.

The current PR incarnation is just that, and I would appreciate if we could do it this way.

Do you need a tracking task or anything that would make it easier for you to fix this locale issue?
