From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: booting with bcachefs compression on is broken
Date: Mon, 06 May 2024 06:04:57 +0000
Message-ID: <309388.c2095252971@nixpkgs.nixlore.dev>
In-Reply-To: <309388@nixpkgs.nixlore.dev>
References: <309388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309388#issuecomment-2095252971
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you share part of your configuration related to disks and encryption?
Just so we are clear you have been using the latest rc kernel between these tests? 

Pinging @koverstreet for his input. 

EDIT: Kent, they are using encryption with compression in their [configuration](https://github.com/codebam/nixos/blob/c35f66d70829876af8b44c2810933073b180f1b5/hardware-configuration.nix#L21), could that be it?
