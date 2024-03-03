From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugin.fifc: init at 0.1.1
Date: Sun, 03 Mar 2024 10:54:59 +0000
Message-ID: <292987.rc1510238226@nixpkgs.nixlore.dev>
In-Reply-To: <292987.patch.27a75df26c9c@nixpkgs.nixlore.dev>
References: <292987@nixpkgs.nixlore.dev> <292987.patch.27a75df26c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292987#discussion_r1510238226
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "gazorby";
> +    repo = "fifc";
> +    rev = "v${version}";
> +    sha256 = "sha256-p5E4Mx6j8hcM1bDbeftikyhfHxQ+qPDanuM1wNqGm6E=";
> +  };
> +
> +  meta = with lib; {
> +    description = "fifc brings fzf powers on top of fish completion engine and allows customizable completion rules";

```suggestion
    description = "Fzf powers on top of fish completion engine and allows customizable completion rules";
```
> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.

https://nixos.org/manual/nixpkgs/stable/#var-meta-description

How about citing `Configurable fzf completions for fish shell`?
