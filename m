From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc: pkgs{compressDrv,compressDrvWeb} improve clarity
Date: Mon, 05 Aug 2024 13:52:21 +0000
Message-ID: <332466.c2269134394@nixpkgs.nixlore.dev>
In-Reply-To: <332466@nixpkgs.nixlore.dev>
References: <332466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332466#issuecomment-2269134394
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks great, but I can only judge on the surface. Is there a simple-ish way to generate something like https://noogle.dev/f/pkgs/compressDrv locally to review rendered changes?
> 

No unfortunately Not. Usually you would just build the Manual. But this doesnt appear in the Manual yet.

Rendering this into the Manual is a Goal but a little complex, since we want a generic solution.


You could build noogle yourself though. This will Take a while If you do it the First time. 
You can then Override the nixpkgs-master Input with your branch. 

nix build GitHub:nix-community/noogle#ui --override-input nixpkgs-master {your url}
