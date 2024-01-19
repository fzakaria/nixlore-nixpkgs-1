From: "kquote03" <kquote03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Microphone detected but no Sound recieved
Date: Fri, 19 Jan 2024 01:42:25 +0000
Message-ID: <271847.c1899500514@nixpkgs.nixlore.dev>
In-Reply-To: <271847@nixpkgs.nixlore.dev>
References: <271847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271847#issuecomment-1899500514
X-GitHub-Login: kquote03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: It worked! My mic now works without any problems. If anyone has an idea or explanation as to how this problem arose, please tell me :)

i have nooooooooooo idea???! i actually installed fedora on a separate subvolume but with the same home subvolume/partition to dualboot because i did need my mic but nixos was too good to uninstall, and the pipewire service file just "did not exist" in fedora each time i tried to start it, I thought it was a broken symlink, so I deleted the entire systemd folder from my user because I dont user other systemd user services, and I saw that fedora had the same mic issue, so I also removed the wireplumber dirs from my user and saw that it fixed it. I rebooted to nixos and saw that the mic works there too. it's just all happy accidents LOL
