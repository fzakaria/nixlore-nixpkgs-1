From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.141.2
Date: Fri, 21 Jun 2024 14:36:53 +0000
Message-ID: <317564.c2182878944@nixpkgs.nixlore.dev>
In-Reply-To: <317564@nixpkgs.nixlore.dev>
References: <317564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317564#issuecomment-2182878944
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, right. Upstream changed the cargo config for linux to use the `mold` linker recently. I guess that has already made its way to the 0.140.5 release that this PR refers to now?

Should I then add `ld` to `nativeBuildInputs` ?
