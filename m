From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] credo: init at 1.7.4
Date: Sun, 28 Apr 2024 21:11:57 +0000
Message-ID: <290445.rc1582394020@nixpkgs.nixlore.dev>
In-Reply-To: <290445.patch.7936e7cca68c@nixpkgs.nixlore.dev>
References: <290445@nixpkgs.nixlore.dev> <290445.patch.7936e7cca68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290445#discussion_r1582394020
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/credo/default.nix b/pkgs/development/beam-modules/credo/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    wrapProgram $out/bin/credo \
> +      --suffix PATH : ${lib.makeBinPath [ elixir ]} \
> +      --set MIX_REBAR3 ${rebar3}/bin/rebar3
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "http://credo-ci.org/";
> +    description = "A static code analysis tool for the Elixir language with a focus on code consistency and teaching.";

```suggestion
    description = "A static code analysis tool for the Elixir language with a focus on code consistency and teaching";
```
