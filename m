From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq: crashes on launch on aarch64-darwin
Date: Tue, 13 May 2025 09:11:04 +0000
Message-ID: <404821.c2875660939@nixpkgs.nixlore.dev>
In-Reply-To: <404821@nixpkgs.nixlore.dev>
References: <404821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404821#issuecomment-2875660939
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt thanks for your patience and the fix!

Meanwhile @ofalvai confirmed it works on aarch64-darwin. 

Would it help if I test as well?
For that, where exactly do I have to point `nixpkgs.url =` from my `flake.nix` to?
