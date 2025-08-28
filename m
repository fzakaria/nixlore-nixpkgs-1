From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flif: init at 0.4; wuimg: init at 1.3
Date: Thu, 28 Aug 2025 13:00:35 +0000
Message-ID: <412656.r3164764856@nixpkgs.nixlore.dev>
In-Reply-To: <412656@nixpkgs.nixlore.dev>
References: <412656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412656#pullrequestreview-3164764856
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this program work?

I tried to run it out of the `nixpkgs-review` shell and it only coredumps.

```
[nix-shell:~/.cache/nixpkgs-review/pr-412656-1]$ results/wuimg-x86_64-linux/bin/wu ~/Pictures/IMG_7943.jpg
EGL error 0x3004: Bad attribute
Segmentation fault         (core dumped) results/wuimg-x86_64-linux/bin/wu ~/Pictures/IMG_7943.jpg
```
