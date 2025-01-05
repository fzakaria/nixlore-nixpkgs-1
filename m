From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-server: Fix building on Darwin
Date: Sun, 05 Jan 2025 03:08:04 +0000
Message-ID: <371045.c2571483192@nixpkgs.nixlore.dev>
In-Reply-To: <371045@nixpkgs.nixlore.dev>
References: <371045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371045#issuecomment-2571483192
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, the error that occurs is:
```
19:56:19.961 [error] Failed to create cookie file '/build/.erlang.cookie': enoent
```
