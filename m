From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betaflight Configurator won't launch.
Date: Mon, 29 Apr 2024 02:15:16 +0000
Message-ID: <305779.c2081783731@nixpkgs.nixlore.dev>
In-Reply-To: <305779@nixpkgs.nixlore.dev>
References: <305779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305779#issuecomment-2081783731
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading nwjs to 0.84.0 fixes this. Upstream bundles 0.72.0 so they likely haven't seen this yet.
