From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kio (and more): kwallet dependency, should it be excluded?
Date: Fri, 31 Oct 2025 00:13:52 +0000
Message-ID: <416527.c3470770876@nixpkgs.nixlore.dev>
In-Reply-To: <416527@nixpkgs.nixlore.dev>
References: <416527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416527#issuecomment-3470770876
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone running into this kind of thing on 25.05, at least be aware that it's fixed on unstable, so it should be back to normal in 25.11.

Why was the kde ecosystem using `nix-support/propagated-user-env-packages` in such a scattershot manner in the first place? Its use seems fundamentally contrary to nix packaging principles. I can understand maybe the occasional exception, but it definitely shouldn't be used freely like this.
