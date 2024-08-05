From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Mon, 05 Aug 2024 08:06:09 +0000
Message-ID: <332229.r2218306863@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#pullrequestreview-2218306863
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built successfully on nix-community darwin builder.

```log
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/332229/head#google-chrome" --print-out-paths --impure
/nix/store/9wr6004ajfaf1jlwv7b6i6673lagvjcm-google-chrome-127.0.6533.89
johnrtitor@darwin01 ~ % ls /nix/store/9wr6004ajfaf1jlwv7b6i6673lagvjcm-google-chrome-127.0.6533.89                     
Applications bin
johnrtitor@darwin01 ~ % cd /nix/store/9wr6004ajfaf1jlwv7b6i6673lagvjcm-google-chrome-127.0.6533.89                   
johnrtitor@darwin01 ..673lagvjcm-google-chrome-127.0.6533.89 % ls Applications
Google Chrome.app
johnrtitor@darwin01 ..673lagvjcm-google-chrome-127.0.6533.89 % ls bin
google-chrome-stable
```
