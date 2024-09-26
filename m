From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Thu, 26 Sep 2024 10:55:00 +0000
Message-ID: <343185.c2376615158@nixpkgs.nixlore.dev>
In-Reply-To: <343185@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#issuecomment-2376615158
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Add a new commit: `xmake:  fix buildon x86_64 darwin`

Also should use same sdk for CoreServices:
```diff
--     inherit (darwin.apple_sdk.frameworks) CoreServices;
++     inherit (darwin.apple_sdk_11_0.frameworks) CoreServices;
```
