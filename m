From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] indico: init at 3.3.2
Date: Thu, 09 May 2024 17:45:07 +0000
Message-ID: <309071.rc1595780048@nixpkgs.nixlore.dev>
In-Reply-To: <309071.patch.87c14c9ab604@nixpkgs.nixlore.dev>
References: <309071@nixpkgs.nixlore.dev> <309071.patch.87c14c9ab604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309071#discussion_r1595780048
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-multipass/default.nix b/pkgs/development/python-modules/flask-multipass/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    python3.pkgs.flask
> +  ];
> +
> +  pythonImportsCheck = [ "flask_multipass" ];
> +
> +  meta = with lib; {

Remove `with lib;` (+ others below)
See: https://github.com/NixOS/nixpkgs/issues/208242
