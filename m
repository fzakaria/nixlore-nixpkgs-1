From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflyby: init at 1.9.6
Date: Thu, 17 Oct 2024 13:55:26 +0000
Message-ID: <284453.rc1804836601@nixpkgs.nixlore.dev>
In-Reply-To: <284453.rc1571829374@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev> <284453.rc1571829374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453#discussion_r1804836601
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyflyby/package.nix b/pkgs/by-name/py/pyflyby/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pythonImportsCheck = [ "pyflyby" ];
> +
> +  meta = with lib; {
> +    description = "A set of productivity tools for Python";
> +    homepage = "https://github.com/deshaw/pyflyby";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jfvillablanca ];
> +    mainProgram = "py";

This is not solved
