From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 SDDM prompts for password despite the user not having one (NixOS ISO)
Date: Sat, 01 Jun 2024 18:21:17 +0000
Message-ID: <293964.c2143539266@nixpkgs.nixlore.dev>
In-Reply-To: <293964@nixpkgs.nixlore.dev>
References: <293964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293964#issuecomment-2143539266
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there already a workaround for this? I just wanted to install it, but now I don't see any progress.

Switch to tty (`ctrl-alt-Fx`), set password to non-empty one (`sudo passwd nixos`), and then switch back
