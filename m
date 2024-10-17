From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-attn: init at 2.6.3
Date: Thu, 17 Oct 2024 00:36:30 +0000
Message-ID: <344306.rc1803960576@nixpkgs.nixlore.dev>
In-Reply-To: <344306.patch.8cef20fcdd4b@nixpkgs.nixlore.dev>
References: <344306@nixpkgs.nixlore.dev> <344306.patch.8cef20fcdd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344306#discussion_r1803960576
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-attn/default.nix b/pkgs/development/python-modules/flash-attn/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Fast and Memory-Efficient Exact Attention with IO-Awareness";
> +    homepage = "https://github.com/Dao-AILab/flash-attention";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ cfhammill ];
> +    # The package requires CUDA or ROCm, the ROCm build hasn't
> +    # been completed or tested, so broken if not using cuda.

Ah I see the message now
