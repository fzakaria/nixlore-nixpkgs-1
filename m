From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudpan189-go: init at 0.1.3
Date: Fri, 01 Nov 2024 11:40:43 +0000
Message-ID: <312964.rc1825728087@nixpkgs.nixlore.dev>
In-Reply-To: <312964.patch.627542ea2d29@nixpkgs.nixlore.dev>
References: <312964@nixpkgs.nixlore.dev> <312964.patch.627542ea2d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312964#discussion_r1825728087
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudpan189-go/package.nix b/pkgs/by-name/cl/cloudpan189-go/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    install -Dm755 ${startScript} $out/bin/cloudpan189-go
> +  '';
> +
> +  meta = with lib; {
> +    maintainers = with lib.maintainers; [ xddxdd ];
> +    description = "CLI for China Telecom 189 Cloud Drive service, implemented in Go";
> +    homepage = "https://github.com/tickstep/cloudpan189-go";
> +    license = licenses.asl20;

```suggestion
  meta = {
    maintainers = with lib.maintainers; [ xddxdd ];
    description = "CLI for China Telecom 189 Cloud Drive service, implemented in Go";
    homepage = "https://github.com/tickstep/cloudpan189-go";
    license = lib.licenses.asl20;
```
