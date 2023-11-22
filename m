From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Support setting machineId
Date: Wed, 22 Nov 2023 12:15:59 +0000
Message-ID: <268995.c1822662987@nixpkgs.nixlore.dev>
In-Reply-To: <268995@nixpkgs.nixlore.dev>
References: <268995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268995#issuecomment-1822662987
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After speaking about @flokli on this,

@nbraud I would recommend the way forward is to document it in the NixOS manual about which situations may require to use a persistent `machine-id` you pass on the command line and to provide a simple snippet to do so.
More involved situations should probably have an out-of-tree NixOS module to perform the regex testing if needed.
