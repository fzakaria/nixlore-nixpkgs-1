From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns-cloudflare: init at 0.0.9
Date: Tue, 18 Feb 2025 11:46:55 +0000
Message-ID: <383034.rc1959581513@nixpkgs.nixlore.dev>
In-Reply-To: <383034.patch.a7dee58c3909@nixpkgs.nixlore.dev>
References: <383034@nixpkgs.nixlore.dev> <383034.patch.a7dee58c3909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383034#discussion_r1959581513
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/providers/cloudflare/default.nix b/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Cloudflare API provider for octoDNS";
> +    homepage = "https://github.com/octodns/octodns-cloudflare/";
> +    changelog = "https://github.com/octodns/octodns-cloudflare/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ret2pop ];
> +  };

```suggestion
  meta = {
    description = "Cloudflare API provider for octoDNS";
    homepage = "https://github.com/octodns/octodns-cloudflare";
    changelog = "https://github.com/octodns/octodns-cloudflare/blob/${src.rev}/CHANGELOG.md";
    license = lib.licenses.mit;
    maintainers = lib.with maintainers; [ ret2pop ];
  };
```
