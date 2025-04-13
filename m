From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/zitadel: buf resiliency & update script
Date: Sun, 13 Apr 2025 20:08:30 +0000
Message-ID: <389737.c2800104090@nixpkgs.nixlore.dev>
In-Reply-To: <389737@nixpkgs.nixlore.dev>
References: <389737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389737#issuecomment-2800104090
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news, upstream is not ahead and we get the most up to date version right away (also good news, the update script did its job just fine for that).
Not-so-good news, since nixpkgs *master* is quite a bit ahead of the package cache I'll have to keep compiling for a bit longer to see if this actually works (building gcc is fine, but it'll take a while).

I've pushed the changes anyway while my local machine is compiling.
