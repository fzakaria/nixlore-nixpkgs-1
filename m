From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pollymc-unwrapped: init at 8.0
Date: Wed, 10 Jul 2024 04:38:15 +0000
Message-ID: <325889.r2168012443@nixpkgs.nixlore.dev>
In-Reply-To: <325889@nixpkgs.nixlore.dev>
References: <325889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325889#pullrequestreview-2168012443
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on `aarch64-darwin` as well.

```bash
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/325889/merge#pollymc-unwrapped" --print-out-paths
/nix/store/fhxw97rnd6vi5vq3669kvqcrsn4ff4nz-pollymc-unwrapped-8.0
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
