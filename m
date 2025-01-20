From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.lightdm hangs
Date: Mon, 20 Jan 2025 15:30:45 +0000
Message-ID: <375312.c2602714329@nixpkgs.nixlore.dev>
In-Reply-To: <375312@nixpkgs.nixlore.dev>
References: <375312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375312#issuecomment-2602714329
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something might be wrong with preprocessing the to-be-OCRed screenshot.

Before:

```
racnine

R

¢y Mon, 15:10 (O

Alice Foobar

--------- -

e

A
```

After:

```
racnine

R

¢y Mon, 15:01 (O

V4

Satissad

-

--------- -

it

A
```

In any case, bisect still running.
