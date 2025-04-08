From: "hmemcpy" <hmemcpy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: Add libGL as a LD library for JetBrains IDEs
Date: Tue, 08 Apr 2025 13:16:07 +0000
Message-ID: <397059.c2786407086@nixpkgs.nixlore.dev>
In-Reply-To: <397059@nixpkgs.nixlore.dev>
References: <397059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397059#issuecomment-2786407086
X-GitHub-Login: hmemcpy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! You can try it yourself without Copilot: install the [Junie](https://plugins.jetbrains.com/plugin/26104-jetbrains-junie-eap) extension which exhibits the broken behavior. They use a UI library that needs libGL apparently, and without it - the Junie tab appears blank (see the [original issue](https://github.com/NixOS/nixpkgs/issues/386974)).
With the fix - Junie loads its UI just fine. Junie currently supports only IDEA, Webstorm and Goland (but not rust-rover)
