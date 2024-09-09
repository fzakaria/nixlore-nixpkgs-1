From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: fail if we can't set up bootloader
Date: Mon, 09 Sep 2024 07:25:42 +0000
Message-ID: <340522.c2337332690@nixpkgs.nixlore.dev>
In-Reply-To: <340522@nixpkgs.nixlore.dev>
References: <340522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340522#issuecomment-2337332690
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't really clean up after a failure at any point right now. We probably should, but it's hard.
