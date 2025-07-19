From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: issues connecting to VPN regardless of protocal.
Date: Sat, 19 Jul 2025 14:48:08 +0000
Message-ID: <425431.c3092389700@nixpkgs.nixlore.dev>
In-Reply-To: <425431@nixpkgs.nixlore.dev>
References: <425431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425431#issuecomment-3092389700
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@npousette You are correct. Currently, you can enable the openvpn plugin in networkmanager to fix this issue.

`networking.networkmanager.plugins = with pkgs; [ networkmanager-openvpn ];`

That being said, I wonder if there is a method to fix directly when installing the application... I currently have no idea how to do that.
