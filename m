From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.141.2
Date: Thu, 20 Jun 2024 15:14:25 +0000
Message-ID: <317564.c2180953384@nixpkgs.nixlore.dev>
In-Reply-To: <317564@nixpkgs.nixlore.dev>
References: <317564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317564#issuecomment-2180953384
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right. Upstream changed the cargo config for linux to use the `mold` linker recently. I guess that has already made its way to the 0.140.5 release that this PR refers to now?
