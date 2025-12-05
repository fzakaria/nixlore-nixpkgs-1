From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Fri, 05 Dec 2025 01:26:09 +0000
Message-ID: <333702.c3614944604@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-3614944604
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can essentially do arbitrary things in a FOD, the main thing is you are just limited in what you can reference (you cannot reference store paths). So for example you could not use symlinks or rewriting `/bin` to store paths (well you can but it would take some more machinery and finagling)
