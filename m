From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: style guide for use of `with`
Date: Fri, 01 Mar 2024 21:19:10 +0000
Message-ID: <292468.c1973933236@nixpkgs.nixlore.dev>
In-Reply-To: <292468@nixpkgs.nixlore.dev>
References: <292468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-1973933236
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[the nix best practices page](https://nix.dev/guides/best-practices#with-scopes) seems to imply that `with` should basically never be used, this seems very extreme and would require rewriting basically every file in nixpkgs.

if we instead just recommend limiting its use to `meta = with lib; { }` and `maintainers = with maintainers; [ ]`, that would allow most unproblematic usages of `with` to continue, while discouraging unusual and sometimes problematic usages.
