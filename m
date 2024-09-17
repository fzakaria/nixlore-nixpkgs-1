From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Tue, 17 Sep 2024 09:03:19 +0000
Message-ID: <341596.r2308850858@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#pullrequestreview-2308850858
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This should have never been a thing if I'm honest and the automatic selection iteration that we have now is even worse. Let's rip off the band-aid.

Could you just yank the code completely and make this an alias for the default `linuxPackages`?

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
