From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copilot-language-server: init at 1.273.0
Date: Tue, 18 Feb 2025 12:20:56 +0000
Message-ID: <381276.c2665551084@nixpkgs.nixlore.dev>
In-Reply-To: <381276@nixpkgs.nixlore.dev>
References: <381276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381276#issuecomment-2665551084
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you use [buildNpmPackage](https://nixos.org/manual/nixpkgs/stable/#javascript-buildNpmPackage) instead of adding to the nodePackages? see: #229475

I am totally aware that building with `buildNpmPackage` would be better, but it seems like GitHub isn't publishing the source code of the package... The npm package was the only reference they gave in [their blog post](https://github.blog/changelog/2025-02-10-copilot-language-server-sdk-is-now-available/). But if they publish it sometime in the future, I could build it from source!

Or do you know where the source code could be found?
