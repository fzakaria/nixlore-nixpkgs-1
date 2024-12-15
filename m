From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmage: to by-name, 1.4.51-dev_2024-01-30_19-35 -> 1.4.51-dev_2024-06-06_19-55
Date: Sun, 15 Dec 2024 13:02:59 +0000
Message-ID: <333894.c2543865817@nixpkgs.nixlore.dev>
In-Reply-To: <333894@nixpkgs.nixlore.dev>
References: <333894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333894#issuecomment-2543865817
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 333894`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xmage

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- xmage

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- xmage

---
```
       > trying http://xmage.today/files/mage-full_1.4.51-dev_2024-06-06_19-55.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download mage-full_1.4.51-dev_2024-06-06_19-55.zip from any mirror
```
Seems like the upstream URLs are not stable, they delete older versions?
