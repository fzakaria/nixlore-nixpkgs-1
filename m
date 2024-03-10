From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnome-online-accounts 3.48` is incompatible with `libxml2 2.12`
Date: Sun, 10 Mar 2024 15:34:46 +0000
Message-ID: <294711.c1987270822@nixpkgs.nixlore.dev>
In-Reply-To: <294711@nixpkgs.nixlore.dev>
References: <294711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294711#issuecomment-1987270822
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.49 is unstable, so that'll make it in as 3.50 with gnome 46 and not before. We probably want to pin libxml to 2.11 within goa instead, or figure out if we can cherry pick patches to fix this for 3.48
