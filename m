From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lanzaboote-tool: init at 0.3.0
Date: Sat, 28 Oct 2023 13:07:02 +0000
Message-ID: <263712.rc1375252444@nixpkgs.nixlore.dev>
In-Reply-To: <263712.rc1375238267@nixpkgs.nixlore.dev>
References: <263712@nixpkgs.nixlore.dev> <263712.rc1375238267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263712#discussion_r1375252444
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Lanzaboote UEFI tooling for SecureBoot enablement on NixOS systems";
> +    homepage = "https://github.com/nix-community/lanzaboote";
> +    license = licenses.gpl3Only;
> +    mainProgram = "lzbt";
> +    maintainers = with maintainers; [ raitobezarius nikstur ];

Right.
