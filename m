From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openseachest: 23.03.1 -> 23.12
Date: Sun, 03 Dec 2023 20:29:24 +0000
Message-ID: <271825.r1761361447@nixpkgs.nixlore.dev>
In-Reply-To: <271825@nixpkgs.nixlore.dev>
References: <271825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271825#pullrequestreview-1761361447
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Basic functions work

```
# ./result/bin/openSeaChest_Basics -i -d /dev/sda | grep Temperature
        Temperature Data:
                Current Temperature (C): 32
                Highest Temperature (C): 44
                Lowest Temperature (C): 0
```

Reviewed-by: justinas <justinas@users.noreply.github.com>
