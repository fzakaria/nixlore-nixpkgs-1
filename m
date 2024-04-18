From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_27: rc2 -> rc3
Date: Thu, 18 Apr 2024 17:33:39 +0000
Message-ID: <305100.rc1571136904@nixpkgs.nixlore.dev>
In-Reply-To: <305100.patch.6e6181d1d81b@nixpkgs.nixlore.dev>
References: <305100@nixpkgs.nixlore.dev> <305100.patch.6e6181d1d81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305100#discussion_r1571136904
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/ex_doc/default.nix b/pkgs/development/beam-modules/ex_doc/default.nix
> @@ -19,7 +19,7 @@ mixRelease {
>    mixFodDeps = fetchMixDeps {
>      pname = "mix-deps-${pname}";
>      inherit src version elixir;
> -    hash = "sha256-ZNHhWCZ3n2Y/XCsXVjbu4wbx/J95JdFP/2raACciAUU=";
> +    hash = "sha256-e0lU4TXLY2geO6MI1h0kpdwsGbEyXjIRe0W43337mHk=";

I am unsure why this wasn't caught in #304402
