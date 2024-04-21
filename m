From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: add codemirror.dlang.org to the list of dub mirrors
Date: Sun, 21 Apr 2024 08:48:33 +0000
Message-ID: <301963.c2067964365@nixpkgs.nixlore.dev>
In-Reply-To: <301963@nixpkgs.nixlore.dev>
References: <301963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301963#issuecomment-2067964365
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to have mirrors to keep things building during downtime!

Maybe I'm being a little bit paranoid here, but is it documented anywhere (in docs or official tools) that https://codemirror.dlang.org/packages/ is an authorized mirror of https://code.dlang.org/ ?

It being a subdomain of `dlang.org` isn't sufficient to demonstrate that it's an official mirror. Trust sometimes isn't meant to propagate to subdomains, depending on context.

Ideally it'd be documented on https://dub.pm/dub-reference/suppliers/ .
