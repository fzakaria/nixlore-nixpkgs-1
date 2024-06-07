From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add bash to runtime deps for tailscale
Date: Fri, 07 Jun 2024 22:16:44 +0000
Message-ID: <318078.r2105454661@nixpkgs.nixlore.dev>
In-Reply-To: <318078@nixpkgs.nixlore.dev>
References: <318078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318078#pullrequestreview-2105454661
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Usually I'd favor `runtimeShell`. But I don't want to overthink this.
Bash is being used for `KILLALL_K3S_SH` too.

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
