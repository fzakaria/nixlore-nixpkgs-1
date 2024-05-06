From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: include `pulseaudio` in fhs
Date: Mon, 06 May 2024 08:27:38 +0000
Message-ID: <309485.c2095445472@nixpkgs.nixlore.dev>
In-Reply-To: <309485@nixpkgs.nixlore.dev>
References: <309485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309485#issuecomment-2095445472
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be 1 more missing ingredient (hence draft for now), probably some config file or socket that needs masking within the FHSEnv. When using my bwrapper ( https://github.com/Naxdy/nix-bwrapper ) to sandbox it, with pulseaudio lib, audio delay is fine, but the nixpkgs package is still delayed.
