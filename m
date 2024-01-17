From: "erikdubois" <erikdubois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: chadwm
Date: Wed, 17 Jan 2024 19:52:20 +0000
Message-ID: <281587.c1896573978@nixpkgs.nixlore.dev>
In-Reply-To: <281587@nixpkgs.nixlore.dev>
References: <281587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281587#issuecomment-1896573978
X-GitHub-Login: erikdubois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do believe Imlib2 is installed but we are missing a file **imlib2.h**

If you download the imlib2 package from deepin sourceforge and extract it we see it is part of the scr/lib files

https://sourceforge.net/projects/enlightenment/files/imlib2-src/

![image](https://github.com/NixOS/nixpkgs/assets/10594806/2042e239-5443-4fc9-bd7e-8dfdee141ade)

When I try to find this file on NixOS I can not find it.

I thought I should change the path to the folder/file. But if there is no imlib2.h file.

![image](https://github.com/NixOS/nixpkgs/assets/10594806/fffb3ca2-3439-4555-87c3-4e000fedc944)

Just wondering if I overlooked it or if it is just not available on NixOS.

Imlib2 is installed on the system via this way - I believe?

https://github.com/erikdubois/nixos-configurations/blob/f544e324a2e3d12941bda95f793ded7264fd97e7/riker/desktop-packages.nix#L22
