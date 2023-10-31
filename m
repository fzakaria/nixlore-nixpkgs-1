From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Tue, 31 Oct 2023 17:03:52 +0000
Message-ID: <264454.rc1377912517@nixpkgs.nixlore.dev>
In-Reply-To: <264454@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1377912517
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/portmaster/default.nix b/pkgs/applications/networking/portmaster/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A free and open-source application firewall that does the heavy lifting for you";
> +    homepage = "https://safing.io";
> +    license = licenses.agpl3;
> +    maintainers = with maintainers; [ nyanbinary ];
> +  };
> +}

```suggestion
}

```

possibly that is also meant.
