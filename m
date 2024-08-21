From: "pxp9" <pxp9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warp-taskbar crashes because GTK or does not find its files.
Date: Wed, 21 Aug 2024 07:33:33 +0000
Message-ID: <336280.c2301344572@nixpkgs.nixlore.dev>
In-Reply-To: <336280@nixpkgs.nixlore.dev>
References: <336280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336280#issuecomment-2301344572
X-GitHub-Login: pxp9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

behavior of the service is different in master branch and nixos unstable for some reason

## nixos unstable behavior.

Service launches but `warp-taskbar` not.

![image](https://github.com/user-attachments/assets/0c365cdd-d636-4d9f-93c5-bd4229597d64)

## nixos master behavior

Services not launches as you can see in the `journal` screenshot.
