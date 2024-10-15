From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot: init at 1.5.8
Date: Tue, 15 Oct 2024 21:21:11 +0000
Message-ID: <346844.rc1802034082@nixpkgs.nixlore.dev>
In-Reply-To: <346844.rc1802031097@nixpkgs.nixlore.dev>
References: <346844@nixpkgs.nixlore.dev> <346844.rc1802031097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346844#discussion_r1802034082
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    npm --prefix="$npmRoot" run build-prod
> +  '';
> +
> +  meta = {
> +    description = "Open-source APM & Observability tool";
> +    homepage = "https://coroot.com";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ errnoh ];

fixed!
