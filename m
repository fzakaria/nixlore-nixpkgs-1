From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv fix avd directory, and making config options more available
Date: Sun, 03 Dec 2023 21:06:41 +0000
Message-ID: <265504.r1761367322@nixpkgs.nixlore.dev>
In-Reply-To: <265504@nixpkgs.nixlore.dev>
References: <265504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265504#pullrequestreview-1761367322
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hum, almost good.

Reword like this:

```
androidenv: fix bugs

- Fix the bug in #265479
- New arguments:
  - configOptions
  - deviceName
- Deprecate arguments:
  - enableGPU
```
