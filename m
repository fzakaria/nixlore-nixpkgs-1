From: "astrobeastie" <astrobeastie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spot-automata: init at 2.16.2
Date: Wed, 25 Jun 2025 08:45:22 +0000
Message-ID: <419673.c3003937571@nixpkgs.nixlore.dev>
In-Reply-To: <419673@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673#issuecomment-3003937571
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, and another thing: the website and the repo seem to use only `spot`, not `spot-tools`, and your recipe doesn't seem to disable the libs compilation. Why changing the name?

Unfortunately there is already another package named spot. I am open to other suggestions in how to deal with this
