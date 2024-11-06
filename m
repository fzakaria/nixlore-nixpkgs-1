From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-artifacts-credprovider: init at 1.0.9
Date: Wed, 06 Nov 2024 13:23:35 +0000
Message-ID: <275285.rc1831012046@nixpkgs.nixlore.dev>
In-Reply-To: <275285.rc1830955990@nixpkgs.nixlore.dev>
References: <275285@nixpkgs.nixlore.dev> <275285.rc1830955990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275285#discussion_r1831012046
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-artifacts-credprovider/package.nix b/pkgs/by-name/az/azure-artifacts-credprovider/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  patchPhase = ''
> +    sed -i 's|<TargetFrameworks>.*</TargetFrameworks>|<TargetFramework>net8.0</TargetFramework>|' Build.props
> +  '';
> +  meta = with lib; {
> +    homepage = "https://github.com/microsoft/artifacts-credprovider";
> +    description = "Azure Artifacts Credential Provider";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ anpin ];

force pushed proposed changes
