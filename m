From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit's cdi not completing before docker.service leading to failing containers which require nvidia gpu on boot
Date: Fri, 23 May 2025 15:56:21 +0000
Message-ID: <353059.c2904924789@nixpkgs.nixlore.dev>
In-Reply-To: <353059@nixpkgs.nixlore.dev>
References: <353059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353059#issuecomment-2904924789
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh @quiode, thanks for the heads up and for checking! Exactly; the first version that contains the fix is 28.2.0-rc.1. In the moby repo:

```
❯ git tag --contains 8e57a019dc72e03ffaa24c15f317f6eeef1e1d85
v28.2.0-rc.1
```
