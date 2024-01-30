From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffstat: 1.65 -> 1.66
Date: Tue, 30 Jan 2024 11:30:07 +0000
Message-ID: <284911.r1850951585@nixpkgs.nixlore.dev>
In-Reply-To: <284911@nixpkgs.nixlore.dev>
References: <284911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284911#pullrequestreview-1850951585
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> 1 package failed to build:
>
>    code-server

This one already fails on the base branch:

```
code-server> Installing Code dependencies...
code-server> User agent: yarn/1.22.19 npm/? node/v18.19.0 linux x64
yarn install v1.22.19
warning You don't appear to have an internet connection. Try the --offline flag to use the cache for registry queries.
info No lockfile found.
warning npm-shrinkwrap.json found. This will not be updated or respected. See https://yarnpkg.com/en/docs/migrating-from-npm for more information.
[1/4] Resolving packages...
error An unexpected error occurred: "https://registry.yarnpkg.com/@microsoft%2f1ds-core-js: getaddrinfo EAI_AGAIN registry.yarnpkg.com".
info If you think this is a bug, please open a bug report with the information provided in "/nix/store/fnna9lv2m7laqz7q92lcxyzwahfnm3fg-code-server-4.19.1/libexec/code-server/lib/vscode/yarn-error.log".
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
You may not have the required dependencies to build the native modules.
code-server> Please see https://github.com/coder/code-server/blob/main/docs/npm.md
error Command failed with exit code 1.
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.

error: builder for '/nix/store/yvyk697b2pqbxm8q8gmga2za331w7rgk-code-server-4.19.1.drv' failed with exit code 1;
```

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
