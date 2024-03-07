From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushell: 0.90.1 -> 0.91.0
Date: Thu, 07 Mar 2024 04:59:29 +0000
Message-ID: <293614.c1982349780@nixpkgs.nixlore.dev>
In-Reply-To: <293614@nixpkgs.nixlore.dev>
References: <293614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293614#issuecomment-1982349780
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cant see the link that you are posting. What should we attempt to make true again ?

One of the derivation arguments:
```nix
# string interpolation dependends on a date that is erroring out
# this will be fixed in releases after 0.90.1
, doCheck ? false
```
