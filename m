From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 18:22:51 +0000
Message-ID: <281650.rc1459494699@nixpkgs.nixlore.dev>
In-Reply-To: <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1459494699
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +      --replace "arg(\"killall\")" "arg(\"${killall}/bin/killall\")"
> +    cat src/vpn.rs
> +  '';
> +
> +  meta = with lib; {
> +    description = "Play Hack The Box directly on your system";
> +    homepage = "https://github.com/D3vil0p3r/htb-toolkit";
> +    license = licenses.gpl3Plus;

The license upstream looks a lot like the normal variant of GPL 3, but you're the owner so maybe you could clarify if I'm wrong?

```suggestion
    license = licenses.gpl3Only;
```
