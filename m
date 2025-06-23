From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tombi: init at 0.4.9
Date: Mon, 23 Jun 2025 03:01:42 +0000
Message-ID: <418057.c2994758336@nixpkgs.nixlore.dev>
In-Reply-To: <418057@nixpkgs.nixlore.dev>
References: <418057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418057#issuecomment-2994758336
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
substituteInPlace Cargo.toml \
  --replace-fail 'version = "0.0.0-dev"' 'version = "${finalAttrs.version}"'
```

That's all
