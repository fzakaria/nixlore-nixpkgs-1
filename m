From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4: Fails to cross compile
Date: Tue, 13 May 2025 22:36:42 +0000
Message-ID: <406813.c2878113481@nixpkgs.nixlore.dev>
In-Reply-To: <406813@nixpkgs.nixlore.dev>
References: <406813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406813#issuecomment-2878113481
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only visible option is renaming the `zint` to something else (e.g. `libzint`) and keeping `zint` in `aliases.nix` with a warning.
