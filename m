From: "gbirke" <gbirke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Omf fixups
Date: Thu, 25 Jan 2024 17:15:23 +0000
Message-ID: <269493.c1910649247@nixpkgs.nixlore.dev>
In-Reply-To: <269493@nixpkgs.nixlore.dev>
References: <269493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269493#issuecomment-1910649247
X-GitHub-Login: gbirke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the fixup!
I managed to install oh-my-fish on NixOS 23.11 (from unstable), but not without a hitch: the `@OMF@` placeholder in the `omf-install` "binary" is not replaced with the path to the file in the nix store. I manually executed the installer command, replacing the placeholder with my nix store path. After the installation everything is in ~/.local/share/omf anyway, so it's not a big problem.

I don't know enough about Nix to have any helpful suggestions on how to fix this or if it's just a case of installing a package from unstable, just wanted to point out that you might need a followup PR for this
