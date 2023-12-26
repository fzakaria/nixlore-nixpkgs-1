From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mandoc: misc fixes and improvements
Date: Tue, 26 Dec 2023 02:16:51 +0000
Message-ID: <276527.c1869200226@nixpkgs.nixlore.dev>
In-Reply-To: <276527@nixpkgs.nixlore.dev>
References: <276527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276527#issuecomment-1869200226
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't a 100% understand this yet… Can you give me an example configuration that would need to set `manPath` and `cachePath` to different values?

If someone doesn't need the environment variables (but uses `cfg.settings.manpath` instead), but still wants to generate caches.
