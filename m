From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hiddify: init at 1.5.2
Date: Mon, 15 Jul 2024 06:46:49 +0000
Message-ID: <326367.rc1677373361@nixpkgs.nixlore.dev>
In-Reply-To: <326367.patch.fad51b4165d4@nixpkgs.nixlore.dev>
References: <326367@nixpkgs.nixlore.dev> <326367.patch.fad51b4165d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326367#discussion_r1677373361
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-next/package.nix b/pkgs/by-name/hi/hiddify-next/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +
> +  gitHashes = {
> +    circle_flags = "sha256-dqORH4yj0jU8r9hP9NTjrlEO0ReHt4wds7BhgRPq57g=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria, Reality, Trojan, SSH etc. It’s an open-source, secure and ad-free. ";

```suggestion
    description = "Multi-platform auto-proxy client";
    longDescription = ''
      Multi-platform auto-proxy client, supporting Sing-box, X-ray, TUIC, Hysteria,
      Reality, Trojan, SSH etc. It’s an open-source, secure and ad-free.
    '';
```
