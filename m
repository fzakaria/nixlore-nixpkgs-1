From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] grafanaPlugins.marcusolsson-dynamictext-panel: init at 5.4.0
Date: Thu, 10 Oct 2024 10:55:18 +0000
Message-ID: <347709.c2404768117@nixpkgs.nixlore.dev>
In-Reply-To: <347709@nixpkgs.nixlore.dev>
References: <347709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347709#issuecomment-2404768117
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds:

```
$ nix-build --system x86_64-linux . -A grafanaPlugins.marcusolsson-dynamictext-panel
/nix/store/9iqmsxsrz1rng2vdhpz8iq0g46rc0yiv-marcusolsson-dynamictext-panel-5.4.0
```
```
$ nix-build --system aarch64-linux . -A grafanaPlugins.marcusolsson-dynamictext-panel
/nix/store/v2m2zw7w18xkq6p9qhwfywscj5ccg5jp-marcusolsson-dynamictext-panel-5.4.0
```
