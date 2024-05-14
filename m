From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: are the default arguments for the module system broken?
Date: Tue, 14 May 2024 18:30:59 +0000
Message-ID: <311709.c2110861842@nixpkgs.nixlore.dev>
In-Reply-To: <311709@nixpkgs.nixlore.dev>
References: <311709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311709#issuecomment-2110861842
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default argument support has been attempted, but appears to be impossible to implement for the time being.
Also it's an open question how default arguments and option defaults should interact, or whether they should coexist at all. (note that `_module.args` supports priorities like `mkDefault` just like any other option)

See
- https://github.com/NixOS/nixpkgs/pull/240436
