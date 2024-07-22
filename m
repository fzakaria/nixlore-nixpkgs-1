From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 22 Jul 2024 09:33:53 +0000
Message-ID: <326623.c2242515167@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2242515167
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KFearsoff, could you please re-approve?
I've applied the following change via a [rebase]:

```diff
-echo '#define PACKAGE_GUIVERSION "${builtins.replaceStrings ["_"] [":"] version}_{unknown}__s"' >> ./src/build-version.h
+echo '#define PACKAGE_GUIVERSION "${builtins.replaceStrings ["_"] [":"] version}_unknown__s"' >> ./src/build-version.h
```

[rebase]: https://github.com/NixOS/nixpkgs/compare/8b96e129b034d5b2db9f525acef1fcf51f0a8ea3..641d1d9b0abbb45865cfc9d974b66f0bbbe4daa9
