From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botamusique: 7.2.2 -> 7.2.3
Date: Wed, 03 Jan 2024 16:09:04 +0000
Message-ID: <278354.c1875612891@nixpkgs.nixlore.dev>
In-Reply-To: <278354@nixpkgs.nixlore.dev>
References: <278354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278354#issuecomment-1875612891
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the NixOS test fails:
```
machine # [   10.641556] botamusique[959]: ERROR:root:Unexpected config items '[bot] version' defined in your config file. This is likely caused by a recent change in the names of config items, or the removal of obsolete config items. Please refer to the changelog.
```

This needs to be tested more carefully that one might expect. Even though it's a patch-version increase, it includes 2 years of changes.
