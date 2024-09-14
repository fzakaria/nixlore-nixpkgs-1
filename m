From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: roll forward missed patches to v3.23 and v3.24
Date: Sat, 14 Sep 2024 11:50:27 +0000
Message-ID: <341133.c2350963770@nixpkgs.nixlore.dev>
In-Reply-To: <341133@nixpkgs.nixlore.dev>
References: <341133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341133#issuecomment-2350963770
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`x86_64-linux`

```
3 packages failed to build:
quickgui quickgui.debug quickgui.pubcache

16 packages built:
flet-client-flutter flet-client-flutter.debug flet-client-flutter.pubcache flutter flutter323 flutterPackages-source.beta flutterPackages-source.v3_24 hover python311Packages.flet python311Packages.flet-runtime python311Packages.flet-runtime.dist python311Packages.flet.dist python312Packages.flet python312Packages.flet-runtime python312Packages.flet-runtime.dist python312Packages.flet.dist
```

quickgui log: https://paste.aleksana.moe/--+Cid
