From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: valkey
Date: Mon, 11 May 2026 22:16:21 +0000
Message-ID: <387010.c4425609739@nixpkgs.nixlore.dev>
In-Reply-To: <387010@nixpkgs.nixlore.dev>
References: <387010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387010#issuecomment-4425609739
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Doridian 
May I ask you to go more into detail?
I tried this overlay, but I am still running into that test.

```
    aiocache = prev.pythonPackages.aiocache.overrideAttrs (old: {
      doCheck = false;
      disabledTests = old.disabledTests ++ [ "dual-channel-replication" ];
    });
```
