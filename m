From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tartube: replace youtube-dl with yt-dlp
Date: Wed, 24 Jul 2024 22:23:32 +0000
Message-ID: <328432.c2248996459@nixpkgs.nixlore.dev>
In-Reply-To: <328432@nixpkgs.nixlore.dev>
References: <328432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328432#issuecomment-2248996459
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
nix run github:nixos/nixpkgs/pull/328432/head#tartube
```

```
error: Package ‘python3.12-youtube-dl-2021.12.17’ in /nix/store/d14assbszmy2m136pbxvfqn92mz6azp5-source/pkgs/tools/misc/youtube-dl/default.nix:84 is marked as insecure, refusing to evaluate.
```

In fact it doesn't fix #328418, because doesn't really removes youtube-dl from deps.
