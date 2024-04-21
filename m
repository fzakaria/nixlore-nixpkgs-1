From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pingtunnel: init at 2.8
Date: Sun, 21 Apr 2024 17:51:20 +0000
Message-ID: <295638.rc1573868068@nixpkgs.nixlore.dev>
In-Reply-To: <295638.rc1558034032@nixpkgs.nixlore.dev>
References: <295638@nixpkgs.nixlore.dev> <295638.rc1558034032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295638#discussion_r1573868068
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

The contributing guide states that we should remove those IIRC
