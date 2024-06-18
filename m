From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nautilus-image-converter
Date: Tue, 18 Jun 2024 07:20:26 +0000
Message-ID: <312638.c2175366126@nixpkgs.nixlore.dev>
In-Reply-To: <312638@nixpkgs.nixlore.dev>
References: <312638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312638#issuecomment-2175366126
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also suitable for nix-init, there are two FHS paths we would need to patch:

- https://gitlab.gnome.org/coreyberla/nautilus-image-converter/-/blob/e643b6328fb14605db0c298b937d6bf583fbaa55/src/nautilus-image-rotator.c#L275
- https://gitlab.gnome.org/coreyberla/nautilus-image-converter/-/blob/e643b6328fb14605db0c298b937d6bf583fbaa55/meson.build#L278
