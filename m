From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] g-golf: init at 0.8.5
Date: Sat, 24 May 2025 13:39:25 +0000
Message-ID: <410234.rc2105823961@nixpkgs.nixlore.dev>
In-Reply-To: <410234.patch.91aa338ee763@nixpkgs.nixlore.dev>
References: <410234@nixpkgs.nixlore.dev> <410234.patch.91aa338ee763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410234#discussion_r2105823961
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix b/pkgs/by-name/g-/g-golf-gtk-4-examples/package.nix

These two looks mostly in common, so you can put them together and differentiate with a `selectVariant ? "gtk4"` input. Do you need a demonstration?
