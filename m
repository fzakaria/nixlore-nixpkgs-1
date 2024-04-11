From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Thu, 11 Apr 2024 09:02:38 +0000
Message-ID: <303286.c2049245934@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2049245934
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to have https://nixos.github.io/amis either linked from the homepage or integrated into the homepage. So that people are aware again that there are AWS AMIs for 24.05!
> 
> Happy to coordinate with the marketing team on this

Awesome work. Let's get this work done ... are you able to do this work yourself, or you need some help from the marketing team?

The relevant code is here:
- https://github.com/NixOS/nixos-homepage/blob/main/src/components/pages/download/AWSTable.astro
- https://github.com/NixOS/nixos-homepage/blob/main/flake.nix#L63-L65
