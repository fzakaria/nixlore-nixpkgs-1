From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasmashell needs long to start (Plasma6)
Date: Sat, 09 Mar 2024 23:52:19 +0000
Message-ID: <294595.c1987014725@nixpkgs.nixlore.dev>
In-Reply-To: <294595@nixpkgs.nixlore.dev>
References: <294595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294595#issuecomment-1987014725
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check `journalctl --user --unit plasma-plasmashell`, is there any information there?
