From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoVendor should apply patches before changing to cargoRoot
Date: Thu, 30 Jan 2025 16:16:03 +0000
Message-ID: <377975.c2624941952@nixpkgs.nixlore.dev>
In-Reply-To: <377975@nixpkgs.nixlore.dev>
References: <377975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377975#issuecomment-2624941952
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patchPhase is before buildPhase.
