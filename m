From: "gileri" <gileri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cortex-command-community-project: init at 6.2.2
Date: Mon, 21 Apr 2025 21:53:09 +0000
Message-ID: <400403.c2819577223@nixpkgs.nixlore.dev>
In-Reply-To: <400403@nixpkgs.nixlore.dev>
References: <400403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400403#issuecomment-2819577223
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have this warning when running it on either a pretty new/clean NixOS unstable, nor an Arch with Nix. I don't see what could cause this. Can you share your mount options if you have `/tmp` mounted separately ? When you run `umask`, do you get `0022` ?

I agree that even with this potential bug it could be merged, with it a standard session leaves behind about 40KiB of files in `/tmp`, not a huge deal.

Thank you for the quick review in any case !
