From: "extrange" <extrange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos-unstable: Nerd fonts characters are blank in pkgs.nerd-fonts.jetbrains-mono
Date: Sat, 21 Dec 2024 03:21:07 +0000
Message-ID: <366979.c2557974058@nixpkgs.nixlore.dev>
In-Reply-To: <366979@nixpkgs.nixlore.dev>
References: <366979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366979#issuecomment-2557974058
X-GitHub-Login: extrange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to add, Gnome Console cannot display any Nerd Font: 
![image](https://github.com/user-attachments/assets/84221fa3-6745-4e74-b222-fe5d58da6b79)

VSCode is able to however (`"terminal.integrated.fontFamily": "'JetBrainsMonoNL Nerd Font', 'Courier New', monospace",`)
![image](https://github.com/user-attachments/assets/04276e05-3813-4456-ad6a-44e0eb565859)

Edit: Running `fc-cache -rf` fixes the issue (#57780)
