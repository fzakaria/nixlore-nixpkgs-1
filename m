From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Thu, 21 Dec 2023 16:34:24 +0000
Message-ID: <273769.c1866614115@nixpkgs.nixlore.dev>
In-Reply-To: <273769@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#issuecomment-1866614115
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error build:
```
peertube> yarn install v1.22.19
peertube> [1/4] Resolving packages...
peertube> [2/4] Fetching packages...
peertube> error Can't make a request in offline mode ("https://registry.yarnpkg.com/application_config___application_config_2.0.0.tgz")
peertube> info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
error: builder for '/nix/store/kh6kki0rfy4j7c5ydxfm1lw20fzs1df5-peertube-6.0.2.drv' failed with exit code 1;
       last 10 log lines:
Done in 26.18s.
       > /build/source
```
There's probably something wrong with fetchYarnDeps.

cc @lilyinstarlight
