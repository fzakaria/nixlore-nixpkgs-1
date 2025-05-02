From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibmcloud-cli: 2.30.0 -> 2.34.0
Date: Fri, 02 May 2025 15:27:45 +0000
Message-ID: <403222.c2847495328@nixpkgs.nixlore.dev>
In-Reply-To: <403222@nixpkgs.nixlore.dev>
References: <403222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403222#issuecomment-2847495328
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failure:
```
error: hash mismatch in fixed-output derivation '/nix/store/dgzb3syj7wy332c9fna3hqzsa01qli4g-IBM_Cloud_CLI_2.34.0_linux_arm64.tgz.drv':
         specified: sha256-qNdEahc0RYZDd1SOnnjNXQQQn9Vlv/teq5l4TmKDZWM=
            got:    sha256-MXr6NpO3XhrCbcss3Y+GzkbgQ07iOzmp99lAtfZ8YMk=
```
