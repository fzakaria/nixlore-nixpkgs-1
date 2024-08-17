From: "dalz" <dalz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urlwatch missing beautifulsoup dependency
Date: Sat, 17 Aug 2024 08:09:34 +0000
Message-ID: <335187.c2294785584@nixpkgs.nixlore.dev>
In-Reply-To: <335187@nixpkgs.nixlore.dev>
References: <335187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335187#issuecomment-2294785584
X-GitHub-Login: dalz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is easy only if you already know about it! Could there be an option, like `programs.urlwatch.optionalDependencies`? Or at least tell the user (in the package description maybe) that optional dependencies have to be installed through overlays?
