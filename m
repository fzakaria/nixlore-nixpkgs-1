From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 24.4 -> 25.3
Date: Wed, 22 May 2024 12:17:09 +0000
Message-ID: <264902.c2124650632@nixpkgs.nixlore.dev>
In-Reply-To: <264902@nixpkgs.nixlore.dev>
References: <264902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264902#issuecomment-2124650632
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RE: ofborg

Hypothesis doesn't depend on protobuf and so is broken independently:

```
❯ nix path-info --recursive --derivation nixpkgs#python311Packages.hypothesis | grep protobuf
~
```
