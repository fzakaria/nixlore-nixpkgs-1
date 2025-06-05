From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/peertube: crash on youtubeDL video import
Date: Thu, 05 Jun 2025 13:11:14 +0000
Message-ID: <397475.c2944251527@nixpkgs.nixlore.dev>
In-Reply-To: <397475@nixpkgs.nixlore.dev>
References: <397475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397475#issuecomment-2944251527
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops sorry, indeed it goes further in the process, but another error appears:
```
WARNING: Writing cache to '/nix/store/9f65x9r9hqwnh75j2jcnp11g7a9rf1al-peertube-7.2.0/.cache/yt-dlp/youtube-sts/6ba8ddc3-main.json' failed: Traceback (most recent call last):
  File "/var/lib/peertube/storage/bin/yt-dlp/yt_dlp/cache.py", line 41, in store
    os.makedirs(os.path.dirname(fn), exist_ok=True)
  File "<frozen os>", line 215, in makedirs
  File "<frozen os>", line 215, in makedirs
  File "<frozen os>", line 225, in makedirs
OSError: [Errno 30] Read-only file system: '/nix/store/9f65x9r9hqwnh75j2jcnp11g7a9rf1al-peertube-7.2.0/.cache'
```
Moreover, I have an other error with websockets ([this one](https://github.com/Chocobozzz/PeerTube/issues/5857) exactly), but I don't think it is linked.
