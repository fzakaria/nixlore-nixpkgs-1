From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Mon, 03 Mar 2025 15:51:31 +0000
Message-ID: <386368.c2694831809@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2694831809
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd keep the way systemd-boot handles labels.

![IMG_20250303_211348](https://github.com/user-attachments/assets/2d365cb0-4702-49b0-9b5b-ef3dc3404d64)


To be frank, "NixOS Unstable" is a general term for releases still in testing phase, in this case 25.05 (Warbler).

"cachyos" in my image is just the [tag I define](https://github.com/JohnRTitor/nix-conf/blob/02857d279dfe81b983ebab019ba5a88d0ab1f039/system/default.nix#L47) via `config.system.nixos.tags` for my main specialization.
