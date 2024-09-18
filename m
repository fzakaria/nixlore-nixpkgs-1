From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Garage garage.settings.data_dir not accepting attribute set
Date: Wed, 18 Sep 2024 22:54:27 +0000
Message-ID: <342761.c2359590882@nixpkgs.nixlore.dev>
In-Reply-To: <342761@nixpkgs.nixlore.dev>
References: <342761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342761#issuecomment-2359590882
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the option type was adjusted, but not the other code in the module that checks that value. Shouldn't be too hard to fix.
