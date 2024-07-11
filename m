From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirp: 0.4.0-unstable-2024-05-24 -> 0.4.0-unstable-2024-07-05, python311Packages.suds: init at 1.1.2
Date: Thu, 11 Jul 2024 17:37:14 +0000
Message-ID: <326171.rc1674409873@nixpkgs.nixlore.dev>
In-Reply-To: <326171.patch.a445123f0c8c@nixpkgs.nixlore.dev>
References: <326171@nixpkgs.nixlore.dev> <326171.patch.a445123f0c8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326171#discussion_r1674409873
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
> @@ -10,13 +10,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "kk7ds";
>      repo = "chirp";
> -    rev = "e17c021ba4fc39eea8a2a1de37ef04a0d1253090";
> -    hash = "sha256-YvIRo7g9fxnlf8og5CM2JLf8DeADVkcHdvb4ppS1veE=";
> +    rev = "f28814fff0566dcf6f93ac5b7a79d6d594202757";
> +    hash = "sha256-SQ0j9DGJc48TsaUaesixJT/pMBm9NGw22qapSokj9r8=";
>    };

```suggestion
  };

  build-system = [ setuptools ];
```
