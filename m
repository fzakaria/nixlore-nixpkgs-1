From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Sun, 31 Dec 2023 11:41:37 +0000
Message-ID: <276997.rc1438869828@nixpkgs.nixlore.dev>
In-Reply-To: <276997.rc1438867945@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.rc1438867945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438869828
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.maltego.com";
> +    description = "An open source intelligence and forensics application, enabling to easily gather information about DNS, domains, IP addresses, websites, persons, and so on";
> +    maintainers = with maintainers; [ emilytrau d3vil0p3r ];

On 2022 @emilytrau opened a PR https://github.com/NixOS/nixpkgs/pull/185046 for 4.3.0 (I was aware of this after I created this PR, sorry) and I decided to mix her PR content with the current one (4.6.0), for this reason I added her.
