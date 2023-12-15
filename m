From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiwitalk: init at 0.5.1
Date: Fri, 15 Dec 2023 13:56:23 +0000
Message-ID: <269182.c1857923117@nixpkgs.nixlore.dev>
In-Reply-To: <269182@nixpkgs.nixlore.dev>
References: <269182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269182#issuecomment-1857923117
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot build (`pnpm install --frozen-lockfile --ignore-script` part) with runCommand due to permissions issues.  

log:
```log
 EACCES  EACCES: permission denied, mkdir '/nix/store/dfbrs9s5786xzlfiwy2nwclg5sf299xy-source/node_modules'
```
