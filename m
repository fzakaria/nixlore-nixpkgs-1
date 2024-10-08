From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins.marcusolsson-dynamictext-panel: init at 5.4.0
Date: Tue, 08 Oct 2024 21:17:27 +0000
Message-ID: <345385.c2400837336@nixpkgs.nixlore.dev>
In-Reply-To: <345385@nixpkgs.nixlore.dev>
References: <345385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345385#issuecomment-2400837336
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build --system x86_64-linux . -A grafanaPlugins.marcusolsson-dynamictext-panel
/nix/store/fcnm7hgfdv7gzrbdkzpng107mk1idb5c-marcusolsson-dynamictext-panel-5.4.0
```
```
$ nix-build --system aarch64-linux . -A grafanaPlugins.marcusolsson-dynamictext-panel
/nix/store/8cp7zf3y2ff4dmvhkzg8i2w844sa0w09-marcusolsson-dynamictext-panel-5.4.0
```
