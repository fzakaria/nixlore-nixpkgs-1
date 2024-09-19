From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lgogdownloader 3.12: terminate called after throwing an instance of 'std::length_error'
Date: Thu, 19 Sep 2024 00:29:34 +0000
Message-ID: <342829.c2359672791@nixpkgs.nixlore.dev>
In-Reply-To: <342829@nixpkgs.nixlore.dev>
References: <342829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342829#issuecomment-2359672791
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, I just realized that you're using stable channel. Try `nix run github:nixos/nixpkgs/nixos-unstable#lgogdownloader -- --game wolfenstein_the_old_blood --download --language de` if this one fixed the issue, I will bump the lgogdownloader on stable channel.
