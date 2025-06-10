From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sillytavern: init at 1.13.0
Date: Tue, 10 Jun 2025 19:53:15 +0000
Message-ID: <370468.rc2138663798@nixpkgs.nixlore.dev>
In-Reply-To: <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
References: <370468@nixpkgs.nixlore.dev> <370468.patch.f554cb1b0d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370468#discussion_r2138663798
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```

makeBinaryWrapper is a little bit faster AFAIK, but it doesn't support shell expansions yet. https://github.com/NixOS/nixpkgs/issues/172583, we are not using shell expansions here so it should be fine.
