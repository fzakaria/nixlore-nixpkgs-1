From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.dasbus: Namespace GLib not available when importing package during runtime
Date: Mon, 12 Aug 2024 11:33:17 +0000
Message-ID: <334089.c2283727921@nixpkgs.nixlore.dev>
In-Reply-To: <334089@nixpkgs.nixlore.dev>
References: <334089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334089#issuecomment-2283727921
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding `wrapGAppsHook4` (or 3) to `nativeBuildInputs`.
