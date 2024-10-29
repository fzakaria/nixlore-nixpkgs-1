From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: generating completion/manual by running compiled program breaks cross compilation
Date: Tue, 29 Oct 2024 11:48:16 +0000
Message-ID: <308283.c2443991607@nixpkgs.nixlore.dev>
In-Reply-To: <308283@nixpkgs.nixlore.dev>
References: <308283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2443991607
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying the documentation from buildPackages is definitely the better way to go here.  Emulation is a hack that brings in a large closure and is only supported between some combinations of platforms.  It should be avoided unless absolutely necessary (an example where there's no alternative is gobject-introspection), and this isn't one of those situations.
