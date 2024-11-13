From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] archipelago: build from source
Date: Wed, 13 Nov 2024 03:18:42 +0000
Message-ID: <355563.c2472287056@nixpkgs.nixlore.dev>
In-Reply-To: <355563@nixpkgs.nixlore.dev>
References: <355563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355563#issuecomment-2472287056
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixfmt check is failing because the .NET deps.nix file for enemizer isn't formatted. Something to be looked at.

Pinging @NixOS/nix-formatting to check this, anything I can do to resolve this?
