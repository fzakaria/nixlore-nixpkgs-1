From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] your_spotify: 1.12.0 -> 1.13.0
Date: Sun, 20 Apr 2025 02:10:02 +0000
Message-ID: <400008.c2816947659@nixpkgs.nixlore.dev>
In-Reply-To: <400008@nixpkgs.nixlore.dev>
References: <400008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400008#issuecomment-2816947659
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/4c3hn8ydfdnfq1071kvmmp9a4d86lh46-your_spotify_server-1.13.0.drv' failed with exit code 2;
       last 25 log lines:
       >                 Type '((name: string) => any) & IRouterMatcher<Application<Record<string, any>>, any>' is not assignable to type 'IRouterMatcher<Application<Record<string, any>>, any>'.
       >                   Types of parameters 'name' and 'path' are incompatible.
       >                     Type 'PathParams' is not assignable to type 'string'.
       >                       Type 'RegExp' is not assignable to type 'string'.
       >
       > 70   upload.array("imports", 50),
       >      ~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >
       >   ../../node_modules/@types/express/node_modules/@types/express-serve-static-core/index.d.ts:153:5
       >     153     <
       >             ~
       >     154         P = ParamsDictionary,
       >         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >     ...
       >     162         ...handlers: Array<RequestHandlerParams<P, ResBody, ReqBody, ReqQuery, LocalsObj>>
       >         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >     163     ): T;
       >         ~~~~~~~~~
       >     The last overload is declared here.
       >
       >
       > Found 2 errors in the same file, starting at: src/routes/importer.ts:30
       >
       > error Command failed with exit code 2.
       > info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
       For full logs, run:
         nix log /nix/store/4c3hn8ydfdnfq1071kvmmp9a4d86lh46-your_spotify_server-1.13.0.drv
error: 1 dependencies of derivation '/nix/store/66q3ndw14vzs42wp6my8qq72hjq3hgwr-review-shell.drv' failed to build

```
