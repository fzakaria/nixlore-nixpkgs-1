From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autotier: init at 1.2.0, lib45d: init at 0.3.6, nixos/autotierfs: init module
Date: Mon, 28 Oct 2024 19:33:26 +0000
Message-ID: <335846.c2442455214@nixpkgs.nixlore.dev>
In-Reply-To: <335846@nixpkgs.nixlore.dev>
References: <335846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335846#issuecomment-2442455214
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The config files seem to be being created correctly and in nix repl the fileSystem entry looks about right, but im not seeing it actually being mounted in my nixosvmtest by nix. I can mount it manually so i'm not sure what is up with that, maybe the nixos vm is weird with its filesystems? idk. 
![image](https://github.com/user-attachments/assets/b814c329-3ce6-47ff-856b-65d14e131f76)
