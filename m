From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] invoiceplane: Build from source
Date: Tue, 05 Nov 2024 16:39:23 +0000
Message-ID: <353783.c2457664465@nixpkgs.nixlore.dev>
In-Reply-To: <353783@nixpkgs.nixlore.dev>
References: <353783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353783#issuecomment-2457664465
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 can you help me with this one please :( i get this error when trying to build the web app from source:

```
yarn config v1.22.22
success Set "yarn-offline-mirror" to "/nix/store/pdi4afgpaycsqciwkq7j2czyj6z2x7zd-offline".
Done in 0.04s.
yarn install v1.22.22
[1/4] Resolving packages...
error Couldn't find any versions for "autoprefixer" that matches "^9.8.8" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
```
