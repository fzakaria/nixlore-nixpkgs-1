From: "bbaserdem" <bbaserdem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: syncthing w/ CAP_CHOWN and CAP_FOWNER
Date: Mon, 06 Jul 2026 16:31:18 +0000
Message-ID: <338485.c4895210198@nixpkgs.nixlore.dev>
In-Reply-To: <338485@nixpkgs.nixlore.dev>
References: <338485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338485#issuecomment-4895210198
X-GitHub-Login: bbaserdem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CopyOwnershipFromParent is bugged and pretty much not working; https://github.com/syncthing/syncthing/issues/8399 so not sure if adding this would do anything meaningful. Maybe it would enable sync ownership in folder options without running root, so worth doing this?
