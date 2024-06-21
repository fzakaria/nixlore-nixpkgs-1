From: "jordan-bravo" <jordan-bravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meta.mainProgram set to nonexisting executable for some packages
Date: Fri, 21 Jun 2024 20:50:29 +0000
Message-ID: <298509.c2183438553@nixpkgs.nixlore.dev>
In-Reply-To: <298509@nixpkgs.nixlore.dev>
References: <298509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298509#issuecomment-2183438553
X-GitHub-Login: jordan-bravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the reply.

To set `meta.mainPackage` myself, would it look like this?

```nix
stdenv.mkDerivation rec {
  pname = "caddy";
  # ... other stuff
  version = "latest";
  meta.mainProgram = "caddy";
}
```

I'm not sure if that's the right value.
