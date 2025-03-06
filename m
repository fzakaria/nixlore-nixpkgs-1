From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 135.0.1 -> 136.0; 128.7.0esr -> 128.8.0esr
Date: Thu, 06 Mar 2025 11:31:55 +0000
Message-ID: <386854.c2703585072@nixpkgs.nixlore.dev>
In-Reply-To: <386854@nixpkgs.nixlore.dev>
References: <386854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386854#issuecomment-2703585072
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is how I've been building with icu76:

```
    postPatch = prevAttrs.postPatch + ''
      sed -i 's/icu-i18n/icu-uc &/' js/moz.configure
    '';
```

I have been building it like this (almost) daily for the last 33 days without issues.
