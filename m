From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optinix: 0.1.3 -> 0.1.4
Date: Thu, 13 Feb 2025 09:06:10 +0000
Message-ID: <381645.c2655953977@nixpkgs.nixlore.dev>
In-Reply-To: <381645@nixpkgs.nixlore.dev>
References: <381645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381645#issuecomment-2655953977
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that the only solution is to set
> 
> ```nix
> # Fails in the sandbox with:
> # panic: open /etc/protocols: operation not permitted
> doCheck = !stdenv.hostPlatform.isDarwin;
> ```

Thanks @GaetanLepage. updated
