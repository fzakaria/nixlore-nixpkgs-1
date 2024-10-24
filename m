From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Thu, 24 Oct 2024 10:19:02 +0000
Message-ID: <350909.c2434877756@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2434877756
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd go for

```
nix-repl> darwin.apple_sdk.frameworks.Foundation
«derivation /nix/store/aadqc8mysg7y7h3k75rihsjjaqxb88yd-apple-framework-Foundation-11.0.0.drv»
```

look out for if there are already Frameworks passed into the derivation, it's often destructured because it's a long reference path.
