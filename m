From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] changedetection-io: 0.49.4 -> 0.50.39
Date: Mon, 05 May 2025 06:04:40 +0000
Message-ID: <401277.c2849992819@nixpkgs.nixlore.dev>
In-Reply-To: <401277@nixpkgs.nixlore.dev>
References: <401277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401277#issuecomment-2849992819
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as far as I can tell it needs these dependencies that are not package in Nix yet. 

```
referencing==0.35.1
panzi-json-logic
price-parser
pluggy ~= 1.5
```
