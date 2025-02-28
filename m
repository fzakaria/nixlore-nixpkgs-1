From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: 0.4.19.1 -> 0.4.20, asset fixes and overall cleanup
Date: Fri, 28 Feb 2025 20:01:51 +0000
Message-ID: <385785.r2651636878@nixpkgs.nixlore.dev>
In-Reply-To: <385785@nixpkgs.nixlore.dev>
References: <385785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385785#pullrequestreview-2651636878
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

First, thanks a lot for not only bumping the package, but also addressing #315875 and #315871. I have successfully built OpenRCT2, could load my savegames, and could even listen to the new music.

However, reading the changelog still failed. Within the terminal output, the following was logged:
```
ERROR[/build/source/src/openrct2-ui/windows/Changelog.cpp:283 (ReadFile)]: Unable to read text file
```

Please take another look at your patch. If this PR does not address the changelog issue, just exclude it.

Also thanks for adding yourself as a maintainer. I think I have not played OpenRCT2 in this decade, except checking if it still works after updating it for the nixpkgs.

Next to addressing the supported architectures, would you mind adding @kylerisse as a co-author of the updating commit, since they have created the other PR #385184 first and I would like to see this one merged.

Otherwise, looks good to me and thanks again.
