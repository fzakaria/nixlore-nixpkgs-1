From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ipywebrtc: init at 0.6.0
Date: Tue, 29 Apr 2025 18:11:45 +0000
Message-ID: <402858.rc2067085198@nixpkgs.nixlore.dev>
In-Reply-To: <402858.patch.dc8938ef6574@nixpkgs.nixlore.dev>
References: <402858@nixpkgs.nixlore.dev> <402858.patch.dc8938ef6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402858#discussion_r2067085198
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipywebrtc/default.nix b/pkgs/development/python-modules/ipywebrtc/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  # No tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "ipywebrtc" ];
> +
> +  meta = {
> +    description = "WebRTC and MediaStream API exposed in the Jupyter notebook/lab.";

```suggestion
    description = "WebRTC and MediaStream API exposed in the Jupyter notebook/lab";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
