From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monophony: 2.15.0 -> 3.3.0
Date: Thu, 20 Mar 2025 15:43:17 +0000
Message-ID: <390076.c2740900980@nixpkgs.nixlore.dev>
In-Reply-To: <390076@nixpkgs.nixlore.dev>
References: <390076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390076#issuecomment-2740900980
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I receive this error when running:
```
Traceback (most recent call last):
  File "/nix/store/s9hjz0x3ijhd8xplvmlf5zd91kqsw020-monophony-3.1.4/bin/.monophony-wrapped", line 6, in <module>
    import monophony.backend.cache
ModuleNotFoundError: No module named 'monophony'
```
