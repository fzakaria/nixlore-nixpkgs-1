From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Tue, 27 Aug 2024 19:06:55 +0000
Message-ID: <337261.c2313311824@nixpkgs.nixlore.dev>
In-Reply-To: <337261@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#issuecomment-2313311824
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if I understand the question correctly, but to get `chromium` with `enableWideVine = true` from your local nixpkgs checkout, you can use
```shell
NIXPKGS_ALLOW_UNFREE=1 nix-build -E "(import ./. {}).chromium.override { enableWideVine = true; }"
```
