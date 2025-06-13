From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Galene: pleae don't require a cert
Date: Fri, 13 Jun 2025 12:46:46 +0000
Message-ID: <356170.c2970284484@nixpkgs.nixlore.dev>
In-Reply-To: <356170@nixpkgs.nixlore.dev>
References: <356170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356170#issuecomment-2970284484
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I configure my system to use galene without specifying a certificate, I get:

```
       Failed assertions:
       - Galene needs both certFile and keyFile defined for encryption, or the insecure flag.
```

When I add `services.galene.insecure = true` it runs fine (though without HTTPS).

It might be nice to also expose the option of running under a self-signed cert (or plug in ACME), but the current setup doesn't seem too bad either.
