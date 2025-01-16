From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: peazip
Date: Thu, 16 Jan 2025 11:51:40 +0000
Message-ID: <374281.c2595316840@nixpkgs.nixlore.dev>
In-Reply-To: <374281@nixpkgs.nixlore.dev>
References: <374281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374281#issuecomment-2595316840
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is marked as insecure -- I don't observe a broken build.

```
$ NIXPKGS_ALLOW_INSECURE=1 nix-build -A peazip
```
