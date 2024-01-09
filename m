From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ebpf-usb python application
Date: Tue, 09 Jan 2024 05:20:30 +0000
Message-ID: <279488.rc1445637127@nixpkgs.nixlore.dev>
In-Reply-To: <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
References: <279488@nixpkgs.nixlore.dev> <279488.patch.fbe398d402a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279488#discussion_r1445637127
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eb/ebpf-usb/package.nix b/pkgs/by-name/eb/ebpf-usb/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    sha256 = "n3ttFej9sroTqAOgyAejwKT+aMt/z7HlVPV6CVGPNUQ=";
> +  };
> +
> +  nativeBuildInputs = [ bcc makeWrapper ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    hexdump
> +  ];

```suggestion
  pythonPath = with python3Packages; [
    bcc
    hexdump
  ];
```
