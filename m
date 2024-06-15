From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 15 Jun 2024 10:16:29 +0000
Message-ID: <317959.c2169266879@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2169266879
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add recommendation to avoid meta.description to start with the definite or an indefinite article to pkgs/README.md

Is there any reason for us to do this? Is there any prior context for adding this rule here?

IMO starting the description with "A", "An" or "The" does not affect the correctness of the description and makes it read more naturally. I don't understand at all why we need to avoid it.
