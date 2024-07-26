From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS Studio hangs in uninterruptible sleep since updating from 23.11
Date: Fri, 26 Jul 2024 12:25:09 +0000
Message-ID: <330149.c2252655060@nixpkgs.nixlore.dev>
In-Reply-To: <330149@nixpkgs.nixlore.dev>
References: <330149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330149#issuecomment-2252655060
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the last error... mind running `nix-shell -p libva-utils --run vainfo`?
