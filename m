From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lifeograph: 3.0.2 -> 3.0.3
Date: Thu, 19 Jun 2025 08:14:47 +0000
Message-ID: <418063.c2987162462@nixpkgs.nixlore.dev>
In-Reply-To: <418063@nixpkgs.nixlore.dev>
References: <418063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418063#issuecomment-2987162462
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you also remove:

```
  postInstall = ''
    substituteInPlace $out/share/applications/net.sourceforge.Lifeograph.desktop \
      --replace-fail "Exec=" "Exec=$out/bin/"
  '';
```

https://github.com/NixOS/nixpkgs/issues/308324
