From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dsda-doom: init at 0.27.5
Date: Wed, 31 Jan 2024 18:23:52 +0000
Message-ID: <275291.rc1473279930@nixpkgs.nixlore.dev>
In-Reply-To: <275291.patch.a2d1e1de38f0@nixpkgs.nixlore.dev>
References: <275291@nixpkgs.nixlore.dev> <275291.patch.a2d1e1de38f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275291#discussion_r1473279930
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsda-doom/package.nix b/pkgs/by-name/ds/dsda-doom/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    substituteInPlace src/m_misc.c --replace \
> +      "/usr/share/sounds/sf3/default-GM.sf3" \
> +      "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/kraflab/dsda-doom";
> +    description = "This is a successor of prboom+ with extra tooling for demo recording and playback, with a focus on speedrunning and quality of life";

```suggestion
    description = "A popular Doom source port, successor to PrBoom+";
    longDescription = ''
      A popular Doom source port, successor to PrBoom+ with extra tooling 
      for demo recording and playback, with a focus on speedrunning and 
      quality of life
    '';
```
