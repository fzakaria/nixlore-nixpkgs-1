From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: init at 2.0.0-unstable-2024-12-25
Date: Tue, 03 Sep 2024 19:44:46 +0000
Message-ID: <301666.c2327299001@nixpkgs.nixlore.dev>
In-Reply-To: <301666@nixpkgs.nixlore.dev>
References: <301666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301666#issuecomment-2327299001
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting this error
> 
> ```
> ❯ nix run github:TomaSajt/nixpkgs/mesen2#mesen
> error: builder for '/nix/store/kjwrck5dfaig3bvnxqgw8qxqzm9yami5-mesen-2.0.0-unstable-2024-06-01.drv' failed with exit code 1;
>        last 10 log lines:
>        > patching file UI/Config/ConfigManager.cs
>        > patching file UI/Program.cs
>        > patching file UI/UI.csproj
>        > Running phase: configureNuget
>        > Running phase: updateAutotoolsGnuConfigScriptsPhase
>        > Running phase: configurePhase
>        > Executing dotnetConfigureHook
>        >   Determining projects to restore...
>        > /build/source/UI/UI.csproj : error NU1301: Unable to load the service index for source https://nuget-feed-nightly.avaloniaui.net/v3/index.json.
>        >   Failed to restore /build/source/UI/UI.csproj (in 5.5 sec).
>        For full logs, run 'nix log /nix/store/kjwrck5dfaig3bvnxqgw8qxqzm9yami5-mesen-2.0.0-unstable-2024-06-01.drv'.
> ```

Yes, sorry about that, I should have probably put the PR into draft.

I'm still working on updating to the latest version but I'm having some issues. I'll try to fix this current one for now.
I'll be away this week but I'll try to do what I can.
