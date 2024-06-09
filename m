From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 1.7.7 -> 1.8.3
Date: Sun, 09 Jun 2024 06:58:09 +0000
Message-ID: <317835.c2156355806@nixpkgs.nixlore.dev>
In-Reply-To: <317835@nixpkgs.nixlore.dev>
References: <317835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317835#issuecomment-2156355806
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what probably should be done is add `# nixpkgs-update: no auto update` in the file, OR fix the update script, OR move this line

https://github.com/NixOS/nixpkgs/blob/4f6eb3c339773fc03bab9685a4cda75b661c6581/pkgs/applications/networking/cluster/nomad/default.nix#L55

to `aliases.nix` (since iirc `nixpkgs-update` won't update `nomad_1_7` past 1.7.x, but `nomad` as an attrname has no such restriction in its eyes)
