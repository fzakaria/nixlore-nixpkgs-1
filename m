From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bird: print config file with line numbers to improve debugging
Date: Wed, 28 May 2025 11:22:31 +0000
Message-ID: <411578.c2915945877@nixpkgs.nixlore.dev>
In-Reply-To: <411578@nixpkgs.nixlore.dev>
References: <411578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411578#issuecomment-2915945877
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, and the commit message convention for modules would suggest a message more like this:

```
nixos/bird: print config file with line numbers during config check

Bird configuration errors only print the line number without context.
Printing the configuration file with line numbers helps to identify the
faulty expression.
```

Source: https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions
