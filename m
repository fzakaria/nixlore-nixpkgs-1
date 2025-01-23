From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Thu, 23 Jan 2025 14:07:22 +0000
Message-ID: <357523.c2609900904@nixpkgs.nixlore.dev>
In-Reply-To: <357523@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#issuecomment-2609900904
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @K900 Nop is not the same.
Hi @ElvishJerricco yes i know and is not really the same point.
1. systemd-repart only works with GPT partition tables.
2. The goal is to resize without reboot for cloud image.
3. The the bash point : in futur i can do that in rust/python if you want.
4. Is very limited action and this module is use on server for one basic action.

So yes this module has a real interest thank you for taking these points into consideration.
If you don't want to, I have no intention of fighting on the subject.
The lets you choose this module.
But it will be used in our stacks.
