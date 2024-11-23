From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] `buildFHSEnv`-based derivations in nixpkgs often omit `version`
Date: Sat, 23 Nov 2024 09:56:37 +0000
Message-ID: <336576.c2495422451@nixpkgs.nixlore.dev>
In-Reply-To: <336576@nixpkgs.nixlore.dev>
References: <336576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336576#issuecomment-2495422451
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there relevant documentation about this? If not, maybe this is more of a documentation problem?

I mean, I presume that the `version` parameter has to be documented _somewhere_ (although it's telling that I couldn't actually find said documentation in the two minutes I spent searching the nixpkgs manual). The main reason I bring this up is because tools such as https://search.nixos.org/ and https://repology.org/projects/?inrepo=nix_unstable can't show versions if they aren't set.
