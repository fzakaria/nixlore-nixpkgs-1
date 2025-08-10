From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix transitive weak-deps resolving
Date: Sun, 10 Aug 2025 23:53:51 +0000
Message-ID: <278602.c3172977349@nixpkgs.nixlore.dev>
In-Reply-To: <278602@nixpkgs.nixlore.dev>
References: <278602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278602#issuecomment-3172977349
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we maybe allow users provide a list of attrset so they can specify versions etc like { name ="Foo"; version =....}

Yes, that's been mentioned before -- could you open a separate issue about it?

I've almost got this figured out, will open a PR soon. You can follow along if you like [here](https://github.com/codedownio/nixpkgs/tree/bump-julia-registry-2). Your example currently resolves but fails for a different reason; an artifact dependency on libquadmath.so isn't being picked up at the moment...
