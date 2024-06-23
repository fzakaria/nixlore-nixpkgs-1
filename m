From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cyclonedds-python: init at 0.10.5
Date: Sun, 23 Jun 2024 19:28:21 +0000
Message-ID: <322015.rc1650168132@nixpkgs.nixlore.dev>
In-Reply-To: <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
References: <322015@nixpkgs.nixlore.dev> <322015.patch.fc2d3db3d52c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322015#discussion_r1650168132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclonedds-python/default.nix b/pkgs/development/python-modules/cyclonedds-python/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    python3 -m pytest tests
> +  '';
> +
> +  meta = with lib; {
> +    description = "Python binding for Eclipse Cyclone DDS";
> +    homepage = "https://github.com/eclipse-cyclonedds/cyclonedds-python";
> +    license = licenses.epl20;
> +    maintainers = with maintainers; [ kvik ] ++ teams.python.members;

```suggestion
    maintainers = with maintainers; [ kvik ];
```

Please maintain the package yourself as good as possible.
