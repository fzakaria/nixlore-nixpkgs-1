From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpnote: init at 1.23.9
Date: Mon, 11 Mar 2024 11:54:37 +0000
Message-ID: <294931.r1927628605@nixpkgs.nixlore.dev>
In-Reply-To: <294931@nixpkgs.nixlore.dev>
References: <294931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294931#pullrequestreview-1927628605
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Here's the solution. This really highlight how `with lib;` is wrongly understood and why it is a good idea to remove it!
