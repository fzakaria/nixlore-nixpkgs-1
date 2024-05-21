From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: migrate lib.derivations to doc-comment format
Date: Tue, 21 May 2024 06:22:00 +0000
Message-ID: <312217.rc1607706778@nixpkgs.nixlore.dev>
In-Reply-To: <312217.patch.7f38a9ce115a@nixpkgs.nixlore.dev>
References: <312217@nixpkgs.nixlore.dev> <312217.patch.7f38a9ce115a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312217#discussion_r1607706778
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -61,26 +61,37 @@ in
>          (lazyDerivation { inherit derivation }).passthru
>  
>          (lazyDerivation { inherit derivation }).pythonPath
> +    # Inputs
>  
> +    structured function argument

To follow the same format from #303811:

```suggestion
    Takes an attribute set with the following attributes
```

I made other comments to bring it back to the same format from that other PR, but I just want to say that I don't think the nested definition listed you created here is bad. Quite the contrary, I think it might make sense to adopt this structure (and go back and change all other existing structures) as long as we change a bit the CSS in the manual to make the nested arguments more prominent.
