From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Sat, 17 Feb 2024 02:41:01 +0000
Message-ID: <278374.rc1493136432@nixpkgs.nixlore.dev>
In-Reply-To: <278374.patch.66129d5e2457@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev> <278374.patch.66129d5e2457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#discussion_r1493136432
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
> @@ -0,0 +1,77 @@
> [...]
> +      "''${gappsWrapperArgs[@]}"
> +      --set NIX_LSS_PREFIX "$out"
> +    )
> +  '';
> +
> +  passthru.tests.standalone = nixosTests.lomiri-system-settings;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
