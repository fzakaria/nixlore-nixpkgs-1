From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: music-assistant: missing sourceProvenance declarations
Date: Tue, 08 Apr 2025 00:34:21 +0000
Message-ID: <396843.c2784934188@nixpkgs.nixlore.dev>
In-Reply-To: <396843@nixpkgs.nixlore.dev>
References: <396843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396843#issuecomment-2784934188
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm yanking the cliraop binaries on master, they don't work anyway and building them from source is not going to happen since they depend on OpenSSL 1.1. This means airplay support is off the table.

As for librespot we are shipping our own binaries since 2127c8d7791233cd860bcf8214bc5bb61c73a68a.

I consider this low priority and will not provide a resolution for NixOS 24.11.
