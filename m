From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.garage: run tests for garage_1_x
Date: Wed, 15 May 2024 07:39:51 +0000
Message-ID: <311776.c2111798709@nixpkgs.nixlore.dev>
In-Reply-To: <311776@nixpkgs.nixlore.dev>
References: <311776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311776#issuecomment-2111798709
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fails:
```
node4 # [   16.586440] garage[858]: Error: TOML decode error: TOML parse error at line 3, column 20
node4 # [   16.588235] garage[858]:   |
node4 # [   16.588473] garage[858]: 3 | replication_mode = 3
node4 # [   16.588802] garage[858]:   |                    ^
node4 # [   16.589127] garage[858]: invalid type: integer `3`, expected a string
```
