From: "0-a-9-5-6" <0-a-9-5-6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: reduce closure size
Date: Wed, 11 Dec 2024 14:37:48 +0000
Message-ID: <364098.r2495873936@nixpkgs.nixlore.dev>
In-Reply-To: <364098@nixpkgs.nixlore.dev>
References: <364098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364098#pullrequestreview-2495873936
X-GitHub-Login: 0-a-9-5-6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like that `node_modules/sharp/src` dir also pulls in `glib.dev`, eventually removing that dir would be a nice goal. But this is already a massive improvement, thanks!

Reviewed-by: 0-a-9-5-6 <0-a-9-5-6@users.noreply.github.com>
