From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE partition manager refuses to touch bcachefs and exfat partitions
Date: Thu, 24 Jul 2025 02:32:50 +0000
Message-ID: <371936.c3111751651@nixpkgs.nixlore.dev>
In-Reply-To: <371936@nixpkgs.nixlore.dev>
References: <371936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371936#issuecomment-3111751651
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use `exfat`.

An easy repro check could be to see if it shows up in the dropdown when creating a new partition - my understanding is that exfat should be an option in that dropdown if the proper packages are installed (and the option is missing for me).

https://github.com/user-attachments/assets/dfba4233-67dc-4d3c-855e-00793c1bc4e5
