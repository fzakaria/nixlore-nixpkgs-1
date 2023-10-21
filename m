From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-totp: init at 0.3.0
Date: Sat, 21 Oct 2023 11:36:57 +0000
Message-ID: <262511.rc1367715266@nixpkgs.nixlore.dev>
In-Reply-To: <262511.rc1367714536@nixpkgs.nixlore.dev>
References: <262511@nixpkgs.nixlore.dev> <262511.rc1367714536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262511#discussion_r1367715266
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tpm2-totp/package.nix b/pkgs/by-name/tp/tpm2-totp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Attest the trustworthiness of a device against a human using time-based one-time passwords";
> +    homepage = "https://github.com/tpm2-software/tpm2-totp";
> +    changelog = "https://github.com/tpm2-software/tpm2-totp/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ raitobezarius ];

Thanks, done
