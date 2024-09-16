From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meow: init at 2.1.3
Date: Mon, 16 Sep 2024 16:08:17 +0000
Message-ID: <342323.rc1761442095@nixpkgs.nixlore.dev>
In-Reply-To: <342323.rc1761427230@nixpkgs.nixlore.dev>
References: <342323@nixpkgs.nixlore.dev> <342323.rc1761427230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342323#discussion_r1761442095
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meow/Cargo.toml.patch b/pkgs/by-name/me/meow/Cargo.toml.patch
> @@ -0,0 +1,5 @@
> +--- a/Cargo.toml
> ++++ b/Cargo.toml
> +@@ -2 +2 @@
> +-name = "meow-cli"
> ++name = "meow"

```
  postInstall = ''
    ln -s $out/bin/meow-cli $out/bin/meow
  '';
```

Also you are the upstream so you decide whatever upstream ships, but don't do dirty tricks here
