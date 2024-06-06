From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nu_plugin_polars: init at 0.94.1
Date: Thu, 06 Jun 2024 17:54:07 +0000
Message-ID: <317269.c2153093232@nixpkgs.nixlore.dev>
In-Reply-To: <317269@nixpkgs.nixlore.dev>
References: <317269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317269#issuecomment-2153093232
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try that again. I managed to get my computer to stop crashing, and turns out `lockFile = "${src}/Cargo.lock"` was causing IFD. I use `cargoHash` now.

Sadly, I still can't build it because the builder is running out of space (probably due to using tmp on tmpfs? I'll try to get that sorted)
