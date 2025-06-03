From: "Treeways" <Treeways@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacedrive: Cannot pass setup screen
Date: Tue, 03 Jun 2025 08:51:48 +0000
Message-ID: <411693.c2934199506@nixpkgs.nixlore.dev>
In-Reply-To: <411693@nixpkgs.nixlore.dev>
References: <411693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411693#issuecomment-2934199506
X-GitHub-Login: Treeways
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, thanks, that got me through the initial screen! Unfortunately, seems like the whole UI is bugged out in a similar way:

![Image](https://github.com/user-attachments/assets/c55e5b0a-f8e9-43fd-be68-508473cbc206)

I keep getting this specific error in the console:
```
  2025-06-03T08:49:43.371977Z  WARN usvg::parser::svgtree: Failed to parse marker-start value: 'none'.
    at /home/runner/.cargo/registry/src/index.crates.io-6f17d22bba15001f/usvg-0.44.0/src/parser/svgtree/mod.rs:288
```

Is there anything I could do to troubleshoot this?
