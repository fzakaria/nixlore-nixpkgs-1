From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Tue, 03 Jun 2025 05:46:35 +0000
Message-ID: <409975.c2933562473@nixpkgs.nixlore.dev>
In-Reply-To: <409975@nixpkgs.nixlore.dev>
References: <409975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409975#issuecomment-2933562473
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Any chance the openscad maintainers can apply https://github.com/openscad/openscad/pull/5914 to openscad-unstable until it's merged?~~ Never mind, I can see a bunch of failing tests. Maybe the manifold people should backport the following bugfix: https://github.com/elalish/manifold/commit/023bb59be97e1573f2055eb1aef066cfee318384.patch?
