From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: unable to override gsettings-desktop-schemas with modified headers
Date: Mon, 24 Feb 2025 15:03:12 +0000
Message-ID: <384705.c2678728982@nixpkgs.nixlore.dev>
In-Reply-To: <384705@nixpkgs.nixlore.dev>
References: <384705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384705#issuecomment-2678728982
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be that `gsettings-desktop-schema` propagated from `gnome-desktop` takes precedence. Try prepending your patched version to `buildInputs`.
