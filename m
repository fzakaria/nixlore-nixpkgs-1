From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 31 Mar 2024 16:05:59 +0000
Message-ID: <294641.c2028808029@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2028808029
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @devusb I am on unstable. I would open an issue, but this is related to this PR rather than to sunshine overall, because if I run it myself, as root, it works fine. It's just the service here that does not.

Sorry, this is hard for me to troubleshoot because I don’t have an NVIDIA card. That said, does it work not using module running as your user but with CAP_SYS_ADMIN? That is what the module does.
