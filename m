From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: poetry
Date: Fri, 03 May 2024 21:16:37 +0000
Message-ID: <308213.c2093775063@nixpkgs.nixlore.dev>
In-Reply-To: <308213@nixpkgs.nixlore.dev>
References: <308213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308213#issuecomment-2093775063
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poetry seems to build fine again for me from the last channel bump on unstable (`63c3a29`)

```
╰─ nix run nixpkgs\#poetry -- --version
Poetry (version 1.8.2)
```

Can someone else confirm?
