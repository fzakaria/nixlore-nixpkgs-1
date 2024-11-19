From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: find system toolchain on macOS Sonoma and earlier
Date: Tue, 19 Nov 2024 14:44:47 +0000
Message-ID: <357132.c2485914944@nixpkgs.nixlore.dev>
In-Reply-To: <357132@nixpkgs.nixlore.dev>
References: <357132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357132#issuecomment-2485914944
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to confirm that this works on both Sonoma and Sequoia. (Though on Sequoia, I tested using the master branch to reduce the number of rebuilds)

```console
❯ nix develop .#hello -c git version
git version 2.39.5 (Apple Git-154)
```
