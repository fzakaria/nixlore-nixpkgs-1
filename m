From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.invidious: unstable-2022-11-28 -> 0.2.6
Date: Thu, 26 Oct 2023 22:44:38 +0000
Message-ID: <262561.r1700745906@nixpkgs.nixlore.dev>
In-Reply-To: <262561@nixpkgs.nixlore.dev>
References: <262561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262561#pullrequestreview-1700745906
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

sorry i forgot to mention you should add `updateScript` to `passthru` so this will automatically be updated by our bot, like so:

```
passthru = {
  updateScript = addonUpdateScript {
    attrPath = "kodi.packages.arrow";
  };
};
```
aside from that all good to go
