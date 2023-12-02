From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asn1editor: init at 0.8.0
Date: Sat, 02 Dec 2023 16:51:47 +0000
Message-ID: <271622.rc1412838147@nixpkgs.nixlore.dev>
In-Reply-To: <271622.patch.55fa0edfb6e1@nixpkgs.nixlore.dev>
References: <271622@nixpkgs.nixlore.dev> <271622.patch.55fa0edfb6e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271622#discussion_r1412838147
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asn1editor/package.nix b/pkgs/by-name/as/asn1editor/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Python based editor for ASN.1 encoded data";
> +    homepage = "https://github.com/Futsch1/asn1editor";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bjornfor ];
> +  };

`meta.mainProgram` should be set
