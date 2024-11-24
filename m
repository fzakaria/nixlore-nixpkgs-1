From: "michael-berg" <michael-berg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hickory-dns (trust-dns) should be built with `dns-over-rustls` and `dns-over-https-rustls` features enabled
Date: Sun, 24 Nov 2024 22:36:57 +0000
Message-ID: <358831.c2496281891@nixpkgs.nixlore.dev>
In-Reply-To: <358831@nixpkgs.nixlore.dev>
References: <358831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358831#issuecomment-2496281891
X-GitHub-Login: michael-berg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that until #358821 is resolved, a manually specified or overridden TOML file is required as the required settings can't yet be specified in the `services.hickory-dns.settings`.
