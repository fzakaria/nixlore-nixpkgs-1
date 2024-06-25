From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: procmail aarch64 cross build failure.
Date: Tue, 25 Jun 2024 12:53:21 +0000
Message-ID: <306096.c2188858842@nixpkgs.nixlore.dev>
In-Reply-To: <306096@nixpkgs.nixlore.dev>
References: <306096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306096#issuecomment-2188858842
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a data point to the weirdness: This doesn't fail when emulatedSystems is set but using a statically linked qemu (e.g. [this](https://github.com/NixOS/nixpkgs/issues/160300#issuecomment-2156003171)).
