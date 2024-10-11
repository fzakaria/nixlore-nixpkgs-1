From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer-bin: fix hash for the second time
Date: Fri, 11 Oct 2024 04:32:14 +0000
Message-ID: <347784.r2361938755@nixpkgs.nixlore.dev>
In-Reply-To: <347784@nixpkgs.nixlore.dev>
References: <347784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347784#pullrequestreview-2361938755
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

got the same hash while building

```
error: hash mismatch in fixed-output derivation '/nix/store/68drc6a1kwmqf70iyy55n5w61s8s5ysh-osu.AppImage.drv':
         specified: sha256-G7+Mr0Zd/p8XUVU5aG7KywvLD2hz2N37kEbm5rlghEw=
            got:    sha256-2H2SPcUm/H/0D9BqBiTFvaCwd0c14/r+oWhyeZdNpoU=
```

Reviewed-by: Guanran928 <Guanran928@users.noreply.github.com>
