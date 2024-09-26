From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: 1.17.5 -> 1.18.0
Date: Thu, 26 Sep 2024 08:13:51 +0000
Message-ID: <344536.c2376255004@nixpkgs.nixlore.dev>
In-Reply-To: <344536@nixpkgs.nixlore.dev>
References: <344536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344536#issuecomment-2376255004
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the approach I took of commiting the lockfile is what is used in nixpkgs. Updating the lockfile inside the derivation I think could result in reproducibility errors, and adding the lockfile is the way to go for now. What I don't like is that the lockfile is gigantic and hard to audit.

I added a comment on `package.nix` to indicate how to update the `package-lock.json` when needed. The package should be good to go now.
