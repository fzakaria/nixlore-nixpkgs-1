From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not a Btrfs subvolume. It's a Bind Mount. nixos-generate-config.pl gets it wrong.
Date: Sat, 11 Jan 2025 19:58:59 +0000
Message-ID: <372559.c2585391286@nixpkgs.nixlore.dev>
In-Reply-To: <372559@nixpkgs.nixlore.dev>
References: <372559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372559#issuecomment-2585391286
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script `nixos-generate-config.pl` does not appear to intelligently acknowledge the existence of bind mounted directories on Btrfs.
