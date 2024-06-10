From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantalaimon: add glib typelib to GI_TYPELIB_PATH
Date: Mon, 10 Jun 2024 21:16:39 +0000
Message-ID: <318904.r2108767710@nixpkgs.nixlore.dev>
In-Reply-To: <318904@nixpkgs.nixlore.dev>
References: <318904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318904#pullrequestreview-2108767710
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should use `wrapGAppsNoGuiHook` + `gobject-introspection` in `nativeBuildInputs` instead. Also will need to prevent double-wrapping

EDIT: corrected
