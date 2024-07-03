From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.ollama: init at 0.5.0
Date: Wed, 03 Jul 2024 14:21:51 +0000
Message-ID: <298676.c2206265375@nixpkgs.nixlore.dev>
In-Reply-To: <298676@nixpkgs.nixlore.dev>
References: <298676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298676#issuecomment-2206265375
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 From what I can tell, ollama-js is just a library, which makes me wonder whether it should be packaged at all. From what I can tell, all node packages in nix have a cli or some interactive artifact; I'm not even sure how js libraries packaged in nix can be used, or if they can be at all. What do you think?

@Kahlenden Why do you want ollama-js to be packaged in nixpkgs? What use case does that enable for you, in what ways can it be used?
