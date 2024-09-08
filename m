From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: add per-instance lxcfs and disk hot-resize
Date: Sun, 08 Sep 2024 15:42:11 +0000
Message-ID: <340542.c2336731210@nixpkgs.nixlore.dev>
In-Reply-To: <340542@nixpkgs.nixlore.dev>
References: <340542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340542#issuecomment-2336731210
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disk hot-resize failing with

```
machine # [   53.512654] incusd[872]: time="2024-09-08T15:06:08Z" level=warning msg="Could not apply quota because disk is in use, deferring until next start" device=root driver=disk instance=instance1 project=default
```
