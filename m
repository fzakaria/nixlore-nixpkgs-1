From: "khionu" <khionu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fido2luks
Date: Wed, 06 Mar 2024 02:41:58 +0000
Message-ID: <288865.c1979976760@nixpkgs.nixlore.dev>
In-Reply-To: <288865@nixpkgs.nixlore.dev>
References: <288865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288865#issuecomment-1979976760
X-GitHub-Login: khionu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shimunn has responded on the issue on the upstream repo, and is asking us to start using 0.3. I'd personally suggest we stick with 0.2 and either vendor it or patch it. The changed files are just Cargo.toml and Cargo.lock, which I'm attaching both of as confirmed working. I'm not sure the preferred way to address it, but I hope this helps.

[Cargo.zip](https://github.com/NixOS/nixpkgs/files/14503894/Cargo.zip)
