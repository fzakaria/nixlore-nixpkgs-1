From: "sleepy-nols" <sleepy-nols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/immich-machine-learning: huggingface-hub permissions error
Date: Sun, 22 Jun 2025 14:45:50 +0000
Message-ID: <418799.c2994255683@nixpkgs.nixlore.dev>
In-Reply-To: <418799@nixpkgs.nixlore.dev>
References: <418799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418799#issuecomment-2994255683
X-GitHub-Login: sleepy-nols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a bit of testing. On 1.132.3 things seem to work fine. I will do a bisect later when I find some time.

```
  nixpkgsTest = import (fetchTarball {
   url = "https://github.com/NixOS/nixpkgs/archive/46224bfbaeaeea01782d54e3dda5bfb4af94309d.tar.gz"; 
    sha256 = "0ki0xln1i5j83fqzx9wbin1m0jwfjyaqzyvjdvmz5kj0s62c9lgl"; 
  }) { };
```
