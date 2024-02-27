From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftop: init at 0.2.1
Date: Tue, 27 Feb 2024 08:47:37 +0000
Message-ID: <291722.rc1503855246@nixpkgs.nixlore.dev>
In-Reply-To: <291722.patch.4060be5bf0ff@nixpkgs.nixlore.dev>
References: <291722@nixpkgs.nixlore.dev> <291722.patch.4060be5bf0ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291722#discussion_r1503855246
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpftop/package.nix b/pkgs/by-name/bp/bpftop/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Bpftop provides a dynamic real-time view of running eBPF programs";
> +    homepage = "https://github.com/Netflix/bpftop";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mfrw ];
> +    mainProgram = "bpftop";
> +  };

```suggestion
  meta = {
    description = "Bpftop provides a dynamic real-time view of running eBPF programs";
    homepage = "https://github.com/Netflix/bpftop";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ mfrw ];
    mainProgram = "bpftop";
  };
```
