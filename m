From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_lightningcss_1.26.0_=E2=86=92_1.27.0?=
Date: Wed, 11 Sep 2024 10:07:35 +0000
Message-ID: <341154.c2343208193@nixpkgs.nixlore.dev>
In-Reply-To: <341154@nixpkgs.nixlore.dev>
References: <341154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341154#issuecomment-2343208193
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually run update scripts for packages like these.

```nix
 nix-shell maintainers/scripts/update.nix --argstr package lightningcss
```

`nix-update-script` did its job perfectly, even updated the `cargoHash`.
