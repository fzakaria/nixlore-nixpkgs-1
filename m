From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmarc-report-converter: init at 0.6.5
Date: Fri, 29 Dec 2023 14:58:45 +0000
Message-ID: <277524.rc1438291333@nixpkgs.nixlore.dev>
In-Reply-To: <277524.patch.f01c62a9206f@nixpkgs.nixlore.dev>
References: <277524@nixpkgs.nixlore.dev> <277524.patch.f01c62a9206f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277524#discussion_r1438291333
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmarc-report-converter/package.nix b/pkgs/by-name/dm/dmarc-report-converter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    '';
> +  };
> +
> +  meta = with lib; {
> +    description = "Convert DMARC report files from xml to human-readable formats.";
> +    homepage = "https://github.com/tierpod/dmarc-report-converter";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Nebucatnetzer ];

mainProgram
