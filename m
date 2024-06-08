From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Sat, 08 Jun 2024 22:27:11 +0000
Message-ID: <318210.c2156209749@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2156209749
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I'm sorry but I can't reproduce your issue. I Ran `nix run github:thilobillerbeck/muse-sounds-manager-nix` and downloaded an example font, and with both 4.3.0 and 4.3.1 I get:

![image](https://github.com/NixOS/nixpkgs/assets/10998835/46ba8609-24a6-46e5-80cb-37d638bcc448)

Before I downloaded the sound fonts I also had that button grayed out. Maybe you simply need to check again?
