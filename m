From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Tue, 28 Jan 2025 13:40:46 +0000
Message-ID: <377105.rc1932185734@nixpkgs.nixlore.dev>
In-Reply-To: <377105.patch.e5c691f343ae@nixpkgs.nixlore.dev>
References: <377105@nixpkgs.nixlore.dev> <377105.patch.e5c691f343ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377105#discussion_r1932185734
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    substituteInPlace src/vanguards/main.py --replace-fail \
> +      'import stem.response.events' 'import stem.socket; import stem.control; import stem.response.events'
> +  '';
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ ForgottenBeast ];
> +    mainProgram = "vanguards";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
    homepage = "https://github.com/mikeperry-tor/vanguards";
```
