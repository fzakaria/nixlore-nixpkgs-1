From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Thu, 26 Dec 2024 10:28:55 +0000
Message-ID: <366956.c2562416221@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#issuecomment-2562416221
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you built it yourself? The build process and the dependency (`undmg`) can be run cross-platform, but it fails to unpack on my NixOS (`x86_64-linux`) laptop.
> 
> @ofborg build thorium



> Have you built it yourself? The build process and the dependency (`undmg`) can be run cross-platform, but it fails to unpack on my NixOS (`x86_64-linux`) laptop.
> 
> @ofborg build thorium

Hmm, It builds on `aarch64-darwin` but when I tried on `aarch64-linux` it gave an error. It's definitely an issue with `undmg`, I tried extracting the dmg manually using the program from nixpkgs as well as from source and got the same error: `error reading`
