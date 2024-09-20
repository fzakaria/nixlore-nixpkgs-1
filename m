From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Fri, 20 Sep 2024 07:57:03 +0000
Message-ID: <343001.rc1768162788@nixpkgs.nixlore.dev>
In-Reply-To: <343001.patch.6ce349124499@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev> <343001.patch.6ce349124499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#discussion_r1768162788
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    + ''
> +      go-bindata -pkg assets -o "assets/ebpf_probe.go" $(find user/bytecode -name "*.o" -printf "./%p ")
> +    '';
> +
> +  vendorHash = "sha256-j5AXZqup0nPUlGWvb4PCLKJFoQx/c4I3PxZB99TTTWA=";
> +
> +  meta = {
> +    description = "Capture SSL/TLS text content without CA certificate Using eBPF.";

```suggestion
    description = "Capture SSL/TLS text content without CA certificate Using eBPF";
```
