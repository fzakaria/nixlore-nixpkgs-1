From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zapzap: init at 4.5.5.2
Date: Tue, 21 Nov 2023 09:58:59 +0000
Message-ID: <268553.rc1400317153@nixpkgs.nixlore.dev>
In-Reply-To: <268553.patch.4ecb17e4cf84@nixpkgs.nixlore.dev>
References: <268553@nixpkgs.nixlore.dev> <268553.patch.4ecb17e4cf84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268553#discussion_r1400317153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "WhatsApp desktop application for Linux ";
> +    homepage = "https://zapzap-linux.github.io/";
> +    mainProgram = "zapzap";
> +    license = licenses.gpl3Only;
> +    changelog = "https://github.com/zapzap-linux/zapzap/releases/tag/${version}";
> +    platforms = platforms.unix;

```suggestion
```
that's the default for buildPythonApplication
