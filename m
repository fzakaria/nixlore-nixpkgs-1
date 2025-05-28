From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.vscoq-language-server: 2.2.1 -> 2.2.5
Date: Wed, 28 May 2025 09:00:13 +0000
Message-ID: <404585.c2915531959@nixpkgs.nixlore.dev>
In-Reply-To: <404585@nixpkgs.nixlore.dev>
References: <404585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404585#issuecomment-2915531959
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that according to opam, this version of vscoq-language-server is compatible with any version of Coq >= 8.18: https://ocaml.org/p/vscoq-language-server/2.2.5
It would thus have been better to introduce a range, like for the previous updates, so that all the `coqPackages` versions get the same vscoq-language-server version.
This is especially important because `vscode-extensions.maximedenes.vscoq` is available at a single version in nixpkgs and the versions of the extension and the server must be the same to be compatible.
I will change this while also updating the server to 2.2.6 (to match the update of the extension which happened in #410879). (EDIT: see #411682.)
