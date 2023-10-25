From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.extrakto unstable-2021...->unstable-2023-10-21
Date: Wed, 25 Oct 2023 06:25:35 +0000
Message-ID: <262607.c1778593660@nixpkgs.nixlore.dev>
In-Reply-To: <262607@nixpkgs.nixlore.dev>
References: <262607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262607#issuecomment-1778593660
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ⚠️ I don't know how to test these changes. The closest I have gotten is to create the following overlay for my own configuration, which I have confirmed to be working. I will try to learn how to test this further if instructed to do so ⚠️

The simplest way to test nixpkgs changes is to use `-I nixpkgs=/.../your-nixpkgs-checkout` on the command line. For example, to rebuild the system using your local nixpkgs: `sudo nixos-rebuild -I nixpkgs=/.../your-nixpkgs-checkout boot`. The same parameters can also be added to e.g. nix-shell.
