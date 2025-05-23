From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf4llm: init at 0.0.17
Date: Fri, 23 May 2025 15:16:07 +0000
Message-ID: <409244.rc2104812131@nixpkgs.nixlore.dev>
In-Reply-To: <409244.patch.82b0ae6601ef@nixpkgs.nixlore.dev>
References: <409244@nixpkgs.nixlore.dev> <409244.patch.82b0ae6601ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409244#discussion_r2104812131
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf4llm/default.nix b/pkgs/development/python-modules/pymupdf4llm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    page.insert_text((72, 72), "Hello, Nix!")
> +    doc.save("input.pdf")
> +
> +    md = pymupdf4llm.to_markdown("input.pdf")
> +    assert isinstance(md, str), "Returned value is not a string"
> +    assert "Hello, Nix!" in md, "Returned value does not contain the expected text"
> +    EOF
> +  '';

```suggestion
    EOF

    runHook postCheck
  '';
```
same here
