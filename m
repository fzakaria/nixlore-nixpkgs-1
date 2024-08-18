From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Positron: init at 2024.08.0-31
Date: Sun, 18 Aug 2024 15:53:15 +0000
Message-ID: <335078.c2295308535@nixpkgs.nixlore.dev>
In-Reply-To: <335078@nixpkgs.nixlore.dev>
References: <335078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335078#issuecomment-2295308535
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kupac thanks for the feedback, I tried in a vm with autoptachelfHook to patch the binary, and get `auto-patchelf: 0 dependencies could not be satisfied` however when trying to run positron (inside the nixos vm or on my host linux non-nixos machine), nothing happens...
