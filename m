From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox VBoxSVGA graphics are disabled / crash depending on hardening
Date: Sat, 13 Apr 2024 02:32:29 +0000
Message-ID: <282717.c2053036067@nixpkgs.nixlore.dev>
In-Reply-To: <282717@nixpkgs.nixlore.dev>
References: <282717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282717#issuecomment-2053036067
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was searching all over for why I could not change my screen resolution in a Windows 10 VM and found this post when searching for the `VBoxDxVk.so` error. Thankfully I don't need 3D acceleration for my tasks (yet), so disabling it allows me to set the guest resolution again. Since you said you needed a log, I have one which shows the errors: [Windows10-2024-04-12-22-21-41.log](https://github.com/NixOS/nixpkgs/files/14964998/Windows10-2024-04-12-22-21-41.log)
