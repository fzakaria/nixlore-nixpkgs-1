From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.asai: 0.3.0 -> 0.3.1
Date: Mon, 09 Dec 2024 20:37:50 +0000
Message-ID: <357868.c2529395023@nixpkgs.nixlore.dev>
In-Reply-To: <357868@nixpkgs.nixlore.dev>
References: <357868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357868#issuecomment-2529395023
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Euh, but the update does fix `string_of_text` for OCaml >=5.2. Is setting `minimalOCamlVersion = "5.2";` acceptable for the package? Or should we keep multiple versions of it in Nixpkgs?
