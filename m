From: "pilonsi" <pilonsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: LTspice
Date: Wed, 31 Dec 2025 17:01:07 +0000
Message-ID: <277711.c3702520195@nixpkgs.nixlore.dev>
In-Reply-To: <277711@nixpkgs.nixlore.dev>
References: <277711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277711#issuecomment-3702520195
X-GitHub-Login: pilonsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made a Flake that builds a LTspice package that contains a matched working wine + LTspice version (with a static url, so no hash changes), a desktop entry with icon and a nice wrapper script that manages install and initial setup: https://codeberg.org/pilonsi/flake-ltspice/
