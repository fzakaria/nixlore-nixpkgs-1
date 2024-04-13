From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coolercontrol.*: 1.1.1 -> 1.2.2
Date: Sat, 13 Apr 2024 09:22:44 +0000
Message-ID: <300711.c2053587018@nixpkgs.nixlore.dev>
In-Reply-To: <300711@nixpkgs.nixlore.dev>
References: <300711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300711#issuecomment-2053587018
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added 2 commits (hope pushing to your branch was okay):

1. Replace `sh` in the `coolercontrold` source with a `runtimeShell`, which saves us the `bash` wrapping in the non-nvidia case.
2. Add an option to enable Nvidia support in the module. Hoping to get it to default on/off based on nvidia driver usage - still tinkering with that.
