From: "bohanubis" <bohanubis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hibernation not being automatic using a swap file
Date: Sat, 27 Jan 2024 12:58:15 +0000
Message-ID: <276374.c1913149816@nixpkgs.nixlore.dev>
In-Reply-To: <276374@nixpkgs.nixlore.dev>
References: <276374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276374#issuecomment-1913149816
X-GitHub-Login: bohanubis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco actually I though it should work out of the box since its not mentioned in the documentation which it should since I don't think these said fixes will be backbported to stable releases of nixos so maybe just add to the laptop section in the documetnation that resume and resume offset are requiered anyway gonna figure out those variables and see if it works
also should this still be open until https://github.com/NixOS/nixpkgs/pull/282022 lands
