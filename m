From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tiptapy: init at 0.20.0
Date: Mon, 10 Mar 2025 16:12:26 +0000
Message-ID: <388727.rc1987613831@nixpkgs.nixlore.dev>
In-Reply-To: <388727.patch.48172066346d@nixpkgs.nixlore.dev>
References: <388727@nixpkgs.nixlore.dev> <388727.patch.48172066346d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388727#discussion_r1987613831
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiptapy/default.nix b/pkgs/development/python-modules/tiptapy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pythonImportsCheck = [ "tiptapy" ];
> +
> +  meta = with lib; {
> +    description = "Library that generates HTML output from JSON export of tiptap editor";
> +    homepage = "https://github.com/stckme/tiptapy";
> +    license = licenses.mit;
> +    maintainers = lib.teams.apm.members;
> +  };

```suggestion
  meta = {
    description = "Library that generates HTML output from JSON export of tiptap editor";
    homepage = "https://github.com/stckme/tiptapy";
    license = lib.licenses.mit;
    maintainers = lib.teams.apm.members;
  };
```

#371862
