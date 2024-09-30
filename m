From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Nu Plugins
Date: Mon, 30 Sep 2024 07:54:15 +0000
Message-ID: <345441.c2382372030@nixpkgs.nixlore.dev>
In-Reply-To: <345441@nixpkgs.nixlore.dev>
References: <345441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345441#issuecomment-2382372030
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please read the explanation in the PR I referenced.  That's what I was doing until a Nushell update broke compatibility.  When this happened, the plugin could not be built against the version of Nushell in nixpkgs, even after modifying the `Cargo.toml` file.  We will just run into this again at some point if the plugin is reintroduced.
