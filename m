From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Wed, 26 Mar 2025 08:52:10 +0000
Message-ID: <392800.c2753635576@nixpkgs.nixlore.dev>
In-Reply-To: <392800@nixpkgs.nixlore.dev>
References: <392800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392800#issuecomment-2753635576
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen

Can you add the following to `doc/redirects.json` ?
This will fix the failing nixpkgs manual build. (Somehow i cannot force push to this pr, I would have just pushed and merged it otherwise) 

```json
  "sec-nixpkgs-release-25.05-lib-additions-improvements": [
    "release-notes.html#sec-nixpkgs-release-25.05-lib-additions-improvements"
  ],
```
