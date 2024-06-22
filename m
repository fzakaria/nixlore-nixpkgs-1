From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter323` does not actually provide the beta version
Date: Sat, 22 Jun 2024 17:15:29 +0000
Message-ID: <321798.c2184113944@nixpkgs.nixlore.dev>
In-Reply-To: <321798@nixpkgs.nixlore.dev>
References: <321798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321798#issuecomment-2184113944
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do other Flutter versions report right? This issue looks very strange as we write the version during build time directly into the Flutter derivation.
