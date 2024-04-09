From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pingtunnel: init at 2.8
Date: Tue, 09 Apr 2024 17:09:25 +0000
Message-ID: <295638.rc1558034032@nixpkgs.nixlore.dev>
In-Reply-To: <295638.patch.125d7728432b@nixpkgs.nixlore.dev>
References: <295638@nixpkgs.nixlore.dev> <295638.patch.125d7728432b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295638#discussion_r1558034032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pingtunnel/package.nix b/pkgs/by-name/pi/pingtunnel/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  vendorHash = "sha256-SkBHFvQn3Q6fl/d1npEspTYhq1YrnusXNWr/Ky4bv64=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  postInstall = "mv $out/bin/cmd $out/bin/pingtunnel";
> +
> +  meta = with lib; {
> +    description = "A tool that send TCP/UDP traffic over ICMP";

```suggestion
    description = "Tool that send TCP/UDP traffic over ICMP";
```
