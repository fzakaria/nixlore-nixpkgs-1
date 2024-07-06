From: "daedric" <daedric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: exodus ("The requested URL returned error: 403")
Date: Sat, 06 Jul 2024 15:09:32 +0000
Message-ID: <313548.c2211793319@nixpkgs.nixlore.dev>
In-Reply-To: <313548@nixpkgs.nixlore.dev>
References: <313548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313548#issuecomment-2211793319
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meanwhile, you can download it via your browser and run: 

    $> nix-prefetch-url file://$HOME/Downloads/exodus-linux-x64-24.19.4.zip

And run `nix-shell -p exodus`.
