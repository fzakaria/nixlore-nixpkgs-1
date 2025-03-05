From: "Hakky54" <Hakky54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Wed, 05 Mar 2025 23:13:29 +0000
Message-ID: <375212.c2702291049@nixpkgs.nixlore.dev>
In-Reply-To: <375212@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#issuecomment-2702291049
X-GitHub-Login: Hakky54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be related to the vendor of JDK? Certificate ripper for example needs to be built with GraalVM JDK. The script in the NixOS pkgs has also the instruction to built a native executable instead of a fat jar being bundled with a JRE. See here for the script https://github.com/NixOS/nixpkgs/blob/f21847f019c57ed1afe9776493bf0bd438e6ad31/pkgs/by-name/ce/certificate-ripper/package.nix#L50-L71
