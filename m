From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Thu, 06 Feb 2025 06:34:27 +0000
Message-ID: <351158.c2638956807@nixpkgs.nixlore.dev>
In-Reply-To: <351158@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#issuecomment-2638956807
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really a fan of what nixfmt does to this ([turns 8 lines of versionPatterns into 66 lines](https://github.com/NixOS/nixpkgs/compare/174c28d74c600be90d86fd2259d55b003f320640..17d3052d48840c334fdd671c1d113571d4099155#diff-b3379a98640b35a5fe4b046150cd2df1639995edf231d18bbad832be6a70b45fR82-R147)), but short of committing a crime (packing version data into strings), I don't know how to keep it short. I'll try to accept it as an ["ugly edge case"](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#drawbacks).
