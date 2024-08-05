From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-small: stop building amazon image
Date: Mon, 05 Aug 2024 06:08:01 +0000
Message-ID: <332339.c2268246877@nixpkgs.nixlore.dev>
In-Reply-To: <332339@nixpkgs.nixlore.dev>
References: <332339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332339#issuecomment-2268246877
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds got to me. Honestly I'd be open moving the entire build out of hydra. But I think that's a larger discussion about the place of images in Hydra. 

Before merging this we should update

https://github.com/NixOS/amis/blob/d4f3499ede3d82d5341f9c36d9c42851a280302f/.github/workflows/upload-legacy-ami.yml#L20
