From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugin.fifc: init at 0.1.1
Date: Sun, 03 Mar 2024 10:55:32 +0000
Message-ID: <292987.rc1510238335@nixpkgs.nixlore.dev>
In-Reply-To: <292987.patch.27a75df26c9c@nixpkgs.nixlore.dev>
References: <292987@nixpkgs.nixlore.dev> <292987.patch.27a75df26c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292987#discussion_r1510238335
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "fifc";
> +    rev = "v${version}";
> +    sha256 = "sha256-p5E4Mx6j8hcM1bDbeftikyhfHxQ+qPDanuM1wNqGm6E=";
> +  };
> +
> +  meta = with lib; {
> +    description = "fifc brings fzf powers on top of fish completion engine and allows customizable completion rules";
> +    homepage = "https://github.com/jethrokuan/z";

```suggestion
    homepage = "https://github.com/gazorby/fifc";
```
