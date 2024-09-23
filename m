From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Mon, 23 Sep 2024 09:26:54 +0000
Message-ID: <343001.rc1771050193@nixpkgs.nixlore.dev>
In-Reply-To: <343001.rc1768162788@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev> <343001.rc1768162788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#discussion_r1771050193
X-GitHub-Login: kirillrdy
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

still not resolved
