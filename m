From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citrix_workspace: fix tray icon, fix vm display crash, fix desktop missing networking
Date: Wed, 25 Jun 2025 13:53:24 +0000
Message-ID: <419707.c3004868159@nixpkgs.nixlore.dev>
In-Reply-To: <419707@nixpkgs.nixlore.dev>
References: <419707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419707#issuecomment-3004868159
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tweaked to change from `--set` to `--prefix` for the extra modules so we don't clobber the existing variable if someone uses it.
