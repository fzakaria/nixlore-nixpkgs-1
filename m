From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] displaylink: 5.8.0-63.33 -> 6.0.0-24
Date: Sun, 30 Jun 2024 20:58:58 +0000
Message-ID: <317292.c2198755511@nixpkgs.nixlore.dev>
In-Reply-To: <317292@nixpkgs.nixlore.dev>
References: <317292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317292#issuecomment-2198755511
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This builds & runs for me, but we should be wary that `evdi` current isn’t compatible with `linux_testing` @ v6.10.0-rc\* [https://github.com/DisplayLink/evdi/issues/469](https://github.com/DisplayLink/evdi/issues/469)

Looks like they released a fix in v1.14.5, though they did not actually close the issue.

https://github.com/DisplayLink/evdi/issues/469#issuecomment-2194215169
