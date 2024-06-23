From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] displaylink: 5.8.0-63.33 -> 6.0.0-24
Date: Sun, 23 Jun 2024 12:16:57 +0000
Message-ID: <317292.r2134265614@nixpkgs.nixlore.dev>
In-Reply-To: <317292@nixpkgs.nixlore.dev>
References: <317292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317292#pullrequestreview-2134265614
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This builds & runs for me, but we should be wary that `evdi` current isn’t compatible with `linux_testing` @ v6.10.0-rc* https://github.com/DisplayLink/evdi/issues/469

Reviewed-by: toastal <toastal@users.noreply.github.com>
