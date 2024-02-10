From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: init at 1.3.0
Date: Sat, 10 Feb 2024 12:43:27 +0000
Message-ID: <272264.rc1485095055@nixpkgs.nixlore.dev>
In-Reply-To: <272264.patch.9b09677d3e72@nixpkgs.nixlore.dev>
References: <272264@nixpkgs.nixlore.dev> <272264.patch.9b09677d3e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272264#discussion_r1485095055
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Scan logs and take action: an alternative to fail2ban";
> +    homepage = "https://framagit.org/ppom/reaction";
> +    changelog = "https://framagit.org/ppom/reaction/-/releases/v${version}";
> +    license = licenses.agpl3Plus;
> +    mainProgram = pname;

```suggestion
    mainProgram = "reaction";
```
