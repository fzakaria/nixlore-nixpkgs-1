From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell: Requesting option to select a shell in the package override
Date: Tue, 18 Mar 2025 12:31:12 +0000
Message-ID: <390873.c2733053430@nixpkgs.nixlore.dev>
In-Reply-To: <390873@nixpkgs.nixlore.dev>
References: <390873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390873#issuecomment-2733053430
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, however, how can I do that without having `runScript` in the list of arguments up top (lines 1 to 27) in the [package](https://github.com/NixOS/nixpkgs/blob/cc46ba94b52238bec10b5a2f533e9a3cd5576fdb/pkgs/by-name/co/conda/package.nix)? (I'm a noob when it comes to Nix language so I am not aware of any other way.)
