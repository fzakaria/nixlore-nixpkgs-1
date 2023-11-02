From: "muiga" <muiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Invalid URL" when updating channels on current nixos-unstable
Date: Thu, 02 Nov 2023 08:20:43 +0000
Message-ID: <264852.c1790266541@nixpkgs.nixlore.dev>
In-Reply-To: <264852@nixpkgs.nixlore.dev>
References: <264852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264852#issuecomment-1790266541
X-GitHub-Login: muiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

followed the above instructions:
# rm /root/.nix-channels
# nix-channel --add https://channels.nixos.org/nixos-unstable nixos
# nix-channel --update

the issue still persists.  Running nix-channel  --list gives the output:
`➜  ~ sudo nix-channel --list
[sudo] password for muiga: 
" "
nixos "https://nixos.org/channels/nixos-unstable
➜  ~ 
`
