From: "Split7fire" <Split7fire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix.settings.system-features cannot be appended to while keeping the default values
Date: Mon, 02 Mar 2026 11:28:25 +0000
Message-ID: <379764.c3983798749@nixpkgs.nixlore.dev>
In-Reply-To: <379764@nixpkgs.nixlore.dev>
References: <379764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379764#issuecomment-3983798749
X-GitHub-Login: Split7fire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, I'm still new to nix, so 
`
config.nix.settings.system-features = lib.mkForce (config.nix.settings.system-features ++ [ "gccarch-skylake" ]);
`
will do the job? Or it will reiterate and add "gccarch-skylake" on each rebuild?
