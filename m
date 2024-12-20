From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regreet program theming options need lib.mkDefault or lib.mkForce to build
Date: Fri, 20 Dec 2024 00:50:51 +0000
Message-ID: <344900.c2556034971@nixpkgs.nixlore.dev>
In-Reply-To: <344900@nixpkgs.nixlore.dev>
References: <344900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344900#issuecomment-2556034971
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem and it's not obvious from the error message, but they set up an alias to the setting, so you need to use `programs.regreet.theme.name` etc

Take a look at all the available preferences here <https://search.nüschtos.de/?option_scope=11&option=programs.regreet.theme.name&query=programs.regreet&scope=NixOS>
