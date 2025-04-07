From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: fix weird package naming and add versions
Date: Mon, 07 Apr 2025 08:34:29 +0000
Message-ID: <396768.c2782458024@nixpkgs.nixlore.dev>
In-Reply-To: <396768@nixpkgs.nixlore.dev>
References: <396768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396768#issuecomment-2782458024
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some examples:

```
nix eval .#androidenv.androidPkgs.all.system-images.v34.default.arm64-v8a.pname
"system-image-34-default-arm64-v8a"
nix eval .#androidenv.androidPkgs.all.system-images.v34.default.arm64-v8a.version
"34-default-arm64-v8a"
nix eval .#androidenv.androidPkgs.all.system-images.v34.default.arm64-v8a.name
"arm64-v8a-34_r04.zip"
```

```
nix eval .#androidenv.androidPkgs.all.packages.build-tools.v34_0_0.pname
"build-tools"
nix eval .#androidenv.androidPkgs.all.packages.build-tools.v34_0_0.version
"34.0.0"
nix eval .#androidenv.androidPkgs.all.packages.build-tools.v34_0_0.name
"build-tools_r34-linux.zip"
```
