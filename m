From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail.webadmin: pin wasm-bindgen-cli version
Date: Wed, 06 Nov 2024 14:46:54 +0000
Message-ID: <353360.c2459948545@nixpkgs.nixlore.dev>
In-Reply-To: <353360@nixpkgs.nixlore.dev>
References: <353360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353360#issuecomment-2459948545
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fyi stalwart.webasmin does not directly depend on `wasm-bindgen-cli` but due to quite some dependencies. To wait for all of them to be updated and then stalwart folks to update all of their will likely leave the package broken for few weeks. If we want to wait we should mark it as broken.
