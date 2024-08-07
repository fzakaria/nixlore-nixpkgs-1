From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.somweb: init at 1.1.0
Date: Wed, 07 Aug 2024 10:19:49 +0000
Message-ID: <332967.rc1706758715@nixpkgs.nixlore.dev>
In-Reply-To: <332967.patch.d5e5482fb4ea@nixpkgs.nixlore.dev>
References: <332967@nixpkgs.nixlore.dev> <332967.patch.d5e5482fb4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332967#discussion_r1706758715
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/somweb/default.nix b/pkgs/development/python-modules/somweb/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "somweb" ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/taarskog/pySOMweb/releases/tag/v${version}";
> +    description = "A client library to control garage door operators produced by SOMMER through their SOMweb device";
> +    homepage = "https://github.com/taarskog/pysomweb";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ uvnikita ];

```suggestion
    maintainers = with maintainers; [ uvnikita ];
    mainProgram = "somweb";
```
