From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.plugins.addPlugins doesn't seem to work with IntelliJ Idea Ultimate 2024.1
Date: Sat, 02 Nov 2024 18:48:42 +0000
Message-ID: <304951.c2453092831@nixpkgs.nixlore.dev>
In-Reply-To: <304951@nixpkgs.nixlore.dev>
References: <304951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304951#issuecomment-2453092831
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tymscar 
I just rebuilt again using `master`, it does still work. For reference, here is my nix file (as .txt due to GitHub restrictions):
[jetbrains.nix.txt](https://github.com/user-attachments/files/17608006/jetbrains.nix.txt)

It contains a fix I needed because https://github.com/NixOS/nixpkgs/pull/321247 isn't merged yet.
