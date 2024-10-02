From: "CyberDruga" <CyberDruga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chatterino2: no window decoration in Gnome on non NixOS
Date: Wed, 02 Oct 2024 23:59:02 +0000
Message-ID: <345644.c2390040016@nixpkgs.nixlore.dev>
In-Reply-To: <345644@nixpkgs.nixlore.dev>
References: <345644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345644#issuecomment-2390040016
X-GitHub-Login: CyberDruga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did more tests by following the build instructions in here 
https://github.com/Chatterino/chatterino2/blob/master/BUILDING_ON_LINUX.md

When building inside a Fedora 39 distrobox and following the instructions specifically for Fedora 39 I get a working chatterino, with window decorations and everything. 

When building inside a nix shell following the instructions described specifically for NixOS I get a chatterino app with no window decorations.
