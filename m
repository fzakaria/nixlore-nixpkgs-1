From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/scrutiny: cleanup; point collector at web app port by default
Date: Wed, 06 Mar 2024 13:15:44 +0000
Message-ID: <293413.c1980852808@nixpkgs.nixlore.dev>
In-Reply-To: <293413@nixpkgs.nixlore.dev>
References: <293413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293413#issuecomment-1980852808
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test scrutiny

Update:

```
       error: cannot coerce an integer to a string

       at /ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-4/nixos/modules/services/monitoring/scrutiny.nix:143:43:

          142|               type = str;
          143|               default = "http://localhost:${cfg.settings.web.listen.port}";
             |                                           ^
          144|               defaultText = literalExpression ''"http://localhost:''${config.services.scrutiny.settings.web.listen.port}"'';
```
