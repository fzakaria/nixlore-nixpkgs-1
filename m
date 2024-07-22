From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPkgs: Fix unsupported hardening flags & rename `androidndkPkgs_23b`
Date: Mon, 22 Jul 2024 04:20:16 +0000
Message-ID: <328791.r2190582343@nixpkgs.nixlore.dev>
In-Reply-To: <328791@nixpkgs.nixlore.dev>
References: <328791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328791#pullrequestreview-2190582343
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, builds on `x64-linux`.

```
❯  nix build "github:nixos/nixpkgs/refs/pull/328791/merge#pkgsCross.armv7a-android-prebuilt.hello" --print-out-paths
/nix/store/rkdjw7jqzh7fi4iabnap1d4j4354zss0-hello-armv7a-unknown-linux-androideabi-2.12.1
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
