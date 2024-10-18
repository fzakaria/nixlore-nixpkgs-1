From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyflyby: init at 1.9.6
Date: Fri, 18 Oct 2024 07:26:38 +0000
Message-ID: <284453.rc1806010409@nixpkgs.nixlore.dev>
In-Reply-To: <284453.rc1571829374@nixpkgs.nixlore.dev>
References: <284453@nixpkgs.nixlore.dev> <284453.rc1571829374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284453#discussion_r1806010409
X-GitHub-Login: GetPsyched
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

This was reverted, because why should it be `tidy-imports`? Upstream clearly emphasises `py`.
