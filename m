From: "fleaz" <fleaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-compute-runtime-legacy1: init at 24.35.30872.32
Date: Sat, 28 Dec 2024 23:33:04 +0000
Message-ID: <368848.c2564556918@nixpkgs.nixlore.dev>
In-Reply-To: <368848@nixpkgs.nixlore.dev>
References: <368848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368848#issuecomment-2564556918
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this on a Core i3-10300T with Frigate and OpenVino.

The `.32` which is packaged here, is apparently still to new (even though they say the 24.35 release track contains the legacy stuff).

I packaged the `.22` version, and this is working for me.

```
 version = "24.35.30872.22";
 hash = "sha256-OI1pyH6g4U6FI2zE63oU9y8e39VgZUO0tSIOsOOon88=";
```
