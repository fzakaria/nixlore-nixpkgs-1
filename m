From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: switch to cargoHash
Date: Sun, 14 Jul 2024 16:59:42 +0000
Message-ID: <327127.r2176687398@nixpkgs.nixlore.dev>
In-Reply-To: <327127@nixpkgs.nixlore.dev>
References: <327127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327127#pullrequestreview-2176687398
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As maintainer for `nickel`, I'm good with the change. Similar to the other cases, it was only introduced due to git dependencies upstream which aren't required anymore:
https://github.com/NixOS/nixpkgs/pull/255266/files#r1327205689

Reviewed-by: felschr <felschr@users.noreply.github.com>
