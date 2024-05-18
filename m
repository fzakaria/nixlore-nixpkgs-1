From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Sat, 18 May 2024 11:05:54 +0000
Message-ID: <312413.rc1605761535@nixpkgs.nixlore.dev>
In-Reply-To: <312413.patch.1bef9c7f26d8@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.patch.1bef9c7f26d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1605761535
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  passthru.tests = {
> +    version = testers.testVersion { package = mcdreforged; };
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://mcdreforged.com";
> +    description = "A rewritten version of MCDaemon, a python tool to control your Minecraft server.";

```suggestion
    description = "A rewritten version of MCDaemon, a python tool to control your Minecraft server";
```
