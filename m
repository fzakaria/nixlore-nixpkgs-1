From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sat, 28 Oct 2023 05:11:04 +0000
Message-ID: <263242.rc1375169576@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1375167152@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1375167152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1375169576
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris_server/default.nix b/pkgs/development/python-modules/mpris_server/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  propagatedBuildInputs = [
> +    emoji
> +    pydbus
> +    pygobject3
> +    unidecode
> +  ];
> +
> +  pythonImportsCheck = [ "mpris_server" ];

> Could you please disable checkPhase explicitly with a brief comment? https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages

Sorry, why? That page seems to say: "Tests should only be disabled if they don't agree with nix", and I don't get any fails
