From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki-bin: Qt fatal: Cannot mix incompatible Qt library (6.6.2) with this library (6.6.1)
Date: Sat, 23 Mar 2024 22:31:04 +0000
Message-ID: <298187.c2016619624@nixpkgs.nixlore.dev>
In-Reply-To: <298187@nixpkgs.nixlore.dev>
References: <298187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298187#issuecomment-2016619624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the bin variant is vendoring qt6, then we probably need to unset some envs otherwise things will often break.
