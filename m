From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangd 18 is missing an include directory that is supposed to be installed
Date: Sat, 02 Nov 2024 22:01:22 +0000
Message-ID: <351962.c2453187852@nixpkgs.nixlore.dev>
In-Reply-To: <351962@nixpkgs.nixlore.dev>
References: <351962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351962#issuecomment-2453187852
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pwaller well, that wrapper script has been causing me even bigger issues than this: https://github.com/NixOS/nixpkgs/issues/348791. So I copied the build code for it and removed all the path setting from the wrapper, which made clangd not be completely broken for me. Version 17 works pretty well, 18 has this issue with the header.
