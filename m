From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump elm node packages
Date: Mon, 15 Apr 2024 08:28:43 +0000
Message-ID: <304198.c2056160733@nixpkgs.nixlore.dev>
In-Reply-To: <304198@nixpkgs.nixlore.dev>
References: <304198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304198#issuecomment-2056160733
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


```
2 packages marked as broken and skipped:
elmPackages.elm-coverage elmPackages.elm-verify-examples

2 packages failed to build:
elmPackages.elm-land elmPackages.elm-pages
```

The marked as broken are not a new thing and were discussed in some past PR.

The failure in elm-land and elm-pages might be a blocker though. cc @zupo @jali-clarke
