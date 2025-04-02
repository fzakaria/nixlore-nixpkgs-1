From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Wed, 02 Apr 2025 19:45:57 +0000
Message-ID: <393113.c2773565502@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2773565502
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build and run Rack 2.6.3 on x86_64-linux from #332358 with NixOS 24.11. No text is shown in the menus and dialogs, so probably a font rendering issue, but also creating a new patch just leaves the whole VCV Rack empty.
