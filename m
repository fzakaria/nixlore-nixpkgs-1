From: "Copcraft22" <Copcraft22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microsoft Edge Sidebar and copilot doesn't work
Date: Sat, 05 Apr 2025 19:26:04 +0000
Message-ID: <345125.c2781053067@nixpkgs.nixlore.dev>
In-Reply-To: <345125@nixpkgs.nixlore.dev>
References: <345125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345125#issuecomment-2781053067
X-GitHub-Login: Copcraft22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i found a solution ok really i was not the guy who solved that but here is the guid that i used 
 # Remove existing Edge installation
sudo apt remove microsoft-edge-stable

# Remove existing configuration files
rm -rf ~/.config/microsoft-edge

# Download and install an older version of Edge
curl -o microsoft-edge-stable_121.0.2277.128-1_amd64.deb https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_121.0.2277.128-1_amd64.deb
sudo apt install ./microsoft-edge-stable_121.0.2277.128-1_amd64.deb

# Update to the latest version of Edge
curl -o microsoft-edge-stable_131.0.2903.112-1_amd64.deb https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_131.0.2903.112-1_amd64.deb
sudo apt install ./microsoft-edge-stable_131.0.2903.112-1_amd64.deb

that was for debian basd linux OSes
