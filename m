From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-manager: build from source, 1.5.2 -> 1.5.3
Date: Fri, 09 May 2025 06:13:42 +0000
Message-ID: <386857.c2865261307@nixpkgs.nixlore.dev>
In-Reply-To: <386857@nixpkgs.nixlore.dev>
References: <386857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386857#issuecomment-2865261307
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mistyttm @TomaSajt Here is a patch that fixes mod installation by using the Proton wine under steam-run (like it does when running the game), updates to 1.5.3, and uses the `finalAttrs` argument from mkDerivation instead of `rec`
[bs-manager-finalAttrs-and-mod-installation-fix.txt](https://github.com/user-attachments/files/20116104/bs-manager-finalAttrs-and-mod-installation-fix.txt)
