From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: remove FOD
Date: Sun, 07 Jul 2024 20:07:11 +0000
Message-ID: <325301.c2212556227@nixpkgs.nixlore.dev>
In-Reply-To: <325301@nixpkgs.nixlore.dev>
References: <325301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325301#issuecomment-2212556227
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the saving would be 3 instead of 1 copy if we had the FOD in our binary cache.
Uncompressed it's 

```
du -sh --apparent-size ./results/linux-firmware/
1.1G    ./results/linux-firmware/
```

and compressed: `376M    ./archive.tar.xz`
