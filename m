From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: migrate to the new rust fetcher
Date: Mon, 18 Nov 2024 16:09:26 +0000
Message-ID: <356385.c2483485843@nixpkgs.nixlore.dev>
In-Reply-To: <356385@nixpkgs.nixlore.dev>
References: <356385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356385#issuecomment-2483485843
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if you intend to add more packages and which

I do not intend to migrate all packages with a Cargo.lock in nixpkgs in this PR, in fact I think it's just more rebuild work, and the packages should be either mass migrated, or migrated when updating.

The packages listed here were decided randomly, and my goal was to find and iron out the bugs before the mass migration and adoption by other packages.

Mass migration PR: https://github.com/NixOS/nixpkgs/pull/356862
