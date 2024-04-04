From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nagiosPlugins: init from pkgs/servers/monitoring/nagios/plugins
Date: Thu, 04 Apr 2024 19:57:01 +0000
Message-ID: <298757.rc1552347493@nixpkgs.nixlore.dev>
In-Reply-To: <298757.patch.8715f2d25ba4@nixpkgs.nixlore.dev>
References: <298757@nixpkgs.nixlore.dev> <298757.patch.8715f2d25ba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298757#discussion_r1552347493
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix b/pkgs/servers/monitoring/nagios-plugins/check_esxi_hardware/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/Napsty/check_esxi_hardware";
> +    changelog = "https://github.com/Napsty/check_esxi_hardware/releases/tag/${version}";
> +    license = lib.licenses.gpl2Only;

https://github.com/Napsty/check_esxi_hardware/blob/7aaaae43376fdceb7daf7bf71a8ff16a82fb545a/check_esxi_hardware.py#L6-L10

```suggestion
    license = lib.licenses.gpl2Plus;
```
