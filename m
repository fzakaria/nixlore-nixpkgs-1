From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugin.fifc: init at 0.1.1
Date: Sun, 03 Mar 2024 12:38:32 +0000
Message-ID: <292987.rc1510256276@nixpkgs.nixlore.dev>
In-Reply-To: <292987.patch.27a75df26c9c@nixpkgs.nixlore.dev>
References: <292987@nixpkgs.nixlore.dev> <292987.patch.27a75df26c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292987#discussion_r1510256276
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/fifc.nix b/pkgs/shells/fish/plugins/fifc.nix
> @@ -0,0 +1,23 @@
> [...]
> +    hash = "sha256-p5E4Mx6j8hcM1bDbeftikyhfHxQ+qPDanuM1wNqGm6E=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Fzf powers on top of fish completion engine and allows customizable completion rules";
> +    homepage = "https://github.com/gazorby/fifc";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [haseeb];

```suggestion
    maintainers = with maintainers; [ hmajid2301 ];
```
It seems that you have registered yourself as `hmajid2301`.
https://gist.github.com/GrahamcOfBorg/785353fbdab54c9ac52dac6d448821c4#file-output-path-comparison-L70-L75
