From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: change wrapGAppsHook to makeWrapper
Date: Mon, 25 Mar 2024 16:09:53 +0000
Message-ID: <284788.c2018370286@nixpkgs.nixlore.dev>
In-Reply-To: <284788@nixpkgs.nixlore.dev>
References: <284788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284788#issuecomment-2018370286
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, `wrapGAppsHook` doesn't seem to be used at all.

The hook runs automatically in `fixupOutputPhase`. Are you sure this is not needed? Often, it is required for file chooser dialogue to work in some environments.

Maybe https://github.com/NixOS/nixpkgs/commit/4abe534795daece815600969c867fd9521099329 should have been reverted instead?
