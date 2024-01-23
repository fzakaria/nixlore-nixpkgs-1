From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hedgedocs "manage_users" does nothing and exists succesfully
Date: Tue, 23 Jan 2024 22:22:44 +0000
Message-ID: <283326.c1907020588@nixpkgs.nixlore.dev>
In-Reply-To: <283326@nixpkgs.nixlore.dev>
References: <283326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283326#issuecomment-1907020588
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is because `node` can't find the required modules on nixos.
