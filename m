From: "jkoking" <jkoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Version of prismlauncher can't see libraries located in The mods directory
Date: Tue, 24 Dec 2024 01:44:58 +0000
Message-ID: <367452.c2560521988@nixpkgs.nixlore.dev>
In-Reply-To: <367452@nixpkgs.nixlore.dev>
References: <367452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367452#issuecomment-2560521988
X-GitHub-Login: jkoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your assistance. I completely misunderstood how nix-dl works. For anyone who needs to figure out what darevations provide, which libraries [nix-index](https://github.com/nix-community/nix-index) is incredibly useful.  `nix-locate --top-level -w  file_name`
