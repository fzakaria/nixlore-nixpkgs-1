From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Fri, 24 Jan 2025 13:55:33 +0000
Message-ID: <376344.c2612588463@nixpkgs.nixlore.dev>
In-Reply-To: <376344@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#issuecomment-2612588463
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the upstream repo. They have a [changelog file](https://github.com/ancwrd1/snx-rs/blob/main/CHANGELOG.md) in there. We should add it to the `meta` attrset like this:
```nix
changelog = "https://github.com/ancwrd1/snx-rs/blob/v${version}/CHANGELOG.md";
``` 

Could you make the change while you are at it, too?
