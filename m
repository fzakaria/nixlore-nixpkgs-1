From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `<name>` as prefix in `types.attrsOf types.submodule` is often unhelpful
Date: Tue, 09 Apr 2024 18:08:08 +0000
Message-ID: <295872.c2045808021@nixpkgs.nixlore.dev>
In-Reply-To: <295872@nixpkgs.nixlore.dev>
References: <295872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295872#issuecomment-2045808021
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


"Meta" is ambiguous in that name. I assume you want it to take the proper meaning of meta, and not refer to the `meta` attribute or something like "name for use in metadata".

`nameName` would solve that, but we can probably do even better.
