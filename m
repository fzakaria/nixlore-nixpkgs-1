From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Store derivation src data in a json file
Date: Sun, 19 Mar 2023 16:34:33 +0000
Message-ID: <295033.c1988793111@nixpkgs.nixlore.dev>
In-Reply-To: <295033@nixpkgs.nixlore.dev>
References: <295033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295033#issuecomment-1988793111
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Can you expand on why it was more annoying to do manual updates to JSON files vs nix files?

I don't think that the convention of storing the source data in a `src.json` file is fragile. JSON advantage is its universality, every language supports it, while only a few languages (only Rust and Haskell, I think) have libraries to parse Nix files.
