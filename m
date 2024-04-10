From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywhat: init at 5.1.0
Date: Wed, 10 Apr 2024 11:54:28 +0000
Message-ID: <300803.rc1559306408@nixpkgs.nixlore.dev>
In-Reply-To: <300803.patch.6b0d0d2e11c0@nixpkgs.nixlore.dev>
References: <300803@nixpkgs.nixlore.dev> <300803.patch.6b0d0d2e11c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300803#discussion_r1559306408
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyWhat/package.nix b/pkgs/by-name/py/pyWhat/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  dependencies = with python.pkgs; [
> +    wheel
> +    click
> +    rich
> +  ];
> +
> +  meta = with lib;{
> +    description = "Identify anything. pyWhat easily lets you identify emails, IP addresses, and more. Feed it a .pcap file or some text and it'll tell you what it is!";

```suggestion
    description = "The easiest way to identify anything";
    longDescription = ''
      Identify anything. pyWhat easily lets you identify emails,
      IP addresses, and more. Feed it a .pcap file or some text
      and it'll tell you what it is!
    '';
```
