From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crusader: init at 0.3.2
Date: Mon, 20 Jan 2025 10:03:30 +0000
Message-ID: <374879.c2601957819@nixpkgs.nixlore.dev>
In-Reply-To: <374879@nixpkgs.nixlore.dev>
References: <374879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374879#issuecomment-2601957819
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe just add `wayland` to `buildInputs` (if running on `linux`).
