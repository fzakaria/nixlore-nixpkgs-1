From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarnConfigHook: apply as a postConfigure hook
Date: Thu, 29 Aug 2024 04:15:59 +0000
Message-ID: <338093.r2267645386@nixpkgs.nixlore.dev>
In-Reply-To: <338093@nixpkgs.nixlore.dev>
References: <338093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338093#pullrequestreview-2267645386
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This makes sense.

Result of `nixpkgs-review pr 338093` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- powerdns-admin

  18 packages built:

- auto-changelog
- coc-diagnostic
- codefresh
- diagnostic-languageserver
- dotenv-cli
- get-graphql-schema
- koodo-reader
- listmonk
- postlight-parser
- screego
- spectral-language-server
- textlint-rule-prh
- treedome
- vim-language-server
- vimPlugins.coc-diagnostic
- xplorer
- yarnConfigHook
- your_spotify

`powerdns-admin` is broken on master.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
