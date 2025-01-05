From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package: go-neb: it's been discontinued
Date: Sun, 05 Jan 2025 02:20:45 +0000
Message-ID: <342663.c2571474309@nixpkgs.nixlore.dev>
In-Reply-To: <342663@nixpkgs.nixlore.dev>
References: <342663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342663#issuecomment-2571474309
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that matrix-hookshot utiziles the [Matrix Application Services](https://element-hq.github.io/synapse/latest/application_services.html).
And that is something which you apparently have to configure in your homeserver config. So to run such a hookshot bot you basically need a matrix homeserver under your administrative control and can't just use some random matrix User account on some third party homeserver. Might make sense from a feature perspective. But that's quite a barrier. :/
