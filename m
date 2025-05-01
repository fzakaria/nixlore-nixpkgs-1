From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: implement overriding
Date: Thu, 01 May 2025 13:44:50 +0000
Message-ID: <358977.c2844873540@nixpkgs.nixlore.dev>
In-Reply-To: <358977@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977#issuecomment-2844873540
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in [the NixOS discourse comment](https://discourse.nixos.org/t/buildfhsenv-overriding/56457/14?u=shamrocklee) I don't think building the overriding interface using `lib.makeOverridable` for packages constructed with `buildFHSEnv` is a good choice.
