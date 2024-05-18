From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Sat, 18 May 2024 11:07:44 +0000
Message-ID: <312413.rc1605761699@nixpkgs.nixlore.dev>
In-Reply-To: <312413.patch.1bef9c7f26d8@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.patch.1bef9c7f26d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1605761699
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    version = testers.testVersion { package = mcdreforged; };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://mcdreforged.com";
> +    description = "A rewritten version of MCDaemon, a python tool to control your Minecraft server.";
> +    mainProgram = "mcdreforged";
> +    license = licenses.lgpl3Plus;

```suggestion
    license = licenses.lgpl3Only;
```

https://github.com/Fallen-Breath/MCDReforged/blob/850e28fce8ad624fbdd9501f5a5faae3d3ef57f3/setup.py#L27

Didn't find a place saying "or later".
