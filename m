From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Tue, 18 Jun 2024 04:56:41 +0000
Message-ID: <320463.c2175002320@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2175002320
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force push my commit with all your recommendation.

Also I edit one line of my derivation to simplify `pname`, `version` and `src` with :
```nix
inherit pname version src;
```
