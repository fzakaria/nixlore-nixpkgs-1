From: "sid115" <sid115@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: Tammy (a matrix client)
Date: Fri, 01 Aug 2025 13:51:26 +0000
Message-ID: <423147.c3144667000@nixpkgs.nixlore.dev>
In-Reply-To: <423147@nixpkgs.nixlore.dev>
References: <423147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423147#issuecomment-3144667000
X-GitHub-Login: sid115
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tammy provides a Flatpak to download on their website. NixOS has [native Flatpak support](https://flatpak.org/setup/NixOS). There is even a [flake to install Flatpaks declaratively](https://github.com/gmodena/nix-flatpak).

Flatpaks have their drawbacks, and a Nix package would be preferable for sure. However, maintaining the package requires a lot of effort for minimal additional value. It's just something to take into consideration.
