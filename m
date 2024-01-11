From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Multiline shebang not working
Date: Thu, 11 Jan 2024 09:52:03 +0000
Message-ID: <280033.c1886746463@nixpkgs.nixlore.dev>
In-Reply-To: <280033@nixpkgs.nixlore.dev>
References: <280033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280033#issuecomment-1886746463
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok thanks, I tried to run the latest nix version via nix shell, but it was of course only in the current shell, while I guess `nix-env nix` would use the system nix. But I have 2 questions:

1. would it be possible to mention the `-S` syntax in the doc that works for any version of nix?
2. is the construction
```
//! ```cargo
//! [dependencies]
//! time = "0.1.25"
//! ```
```
documented somewhere?
