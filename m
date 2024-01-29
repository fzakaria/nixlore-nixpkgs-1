From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.spacy
Date: Mon, 29 Jan 2024 14:26:26 +0000
Message-ID: <284774.c1914802962@nixpkgs.nixlore.dev>
In-Reply-To: <284774@nixpkgs.nixlore.dev>
References: <284774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284774#issuecomment-1914802962
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why this tries to compile when the package lists a dependency for preshed like `"preshed>=3.0.2,<3.1.0"`, shouldn't the build stop earlier because the requirements with preshed 4.0.0 aren't met?
