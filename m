From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushellPlugins: use rustPlatform.bindgenHook
Date: Wed, 17 Apr 2024 08:34:57 +0000
Message-ID: <304663.c2060708572@nixpkgs.nixlore.dev>
In-Reply-To: <304663@nixpkgs.nixlore.dev>
References: <304663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304663#issuecomment-2060708572
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nushellPlugins.gstat` is failing on x86_64-darwin: https://hydra.nixos.org/job/nixpkgs/trunk/nushellPlugins.gstat.x86_64-darwin
