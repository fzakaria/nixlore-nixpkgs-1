From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [24.11] electron{-source,-bin,-chromedriver}: updates, electron-{bin,source,chromedriver}_36: init at 36.1.0
Date: Mon, 12 May 2025 16:19:06 +0000
Message-ID: <406425.c2873202099@nixpkgs.nixlore.dev>
In-Reply-To: <406425@nixpkgs.nixlore.dev>
References: <406425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406425#issuecomment-2873202099
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd regenerate the hashes by doing:
```
for v in 33 34 35 36; do  pkgs/development/tools/electron/binary/update.py update --version $v; done
```

(this also regenerates 33, which update-all wouldn't update)
