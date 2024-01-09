From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: igir ships with prebuild 7zip that won't directly run on nixos
Date: Tue, 09 Jan 2024 14:19:51 +0000
Message-ID: <279695.c1883134168@nixpkgs.nixlore.dev>
In-Reply-To: <279695@nixpkgs.nixlore.dev>
References: <279695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279695#issuecomment-1883134168
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks ! I had only tested zip files for DATs. I feared it would be hard to fix because igir would really want to use the bundled 7zip, but no, it uses the system 7zip when available, so it was easy.
