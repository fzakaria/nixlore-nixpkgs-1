From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hedgedoc (when patched in patchPhase)
Date: Fri, 28 Jun 2024 13:03:30 +0000
Message-ID: <319853.c2196857854@nixpkgs.nixlore.dev>
In-Reply-To: <319853@nixpkgs.nixlore.dev>
References: <319853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319853#issuecomment-2196857854
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with `hedgedoc.nix` containing the exact same text that you posted,

```
nix build $(nix eval --raw --apply "$(cat hedgedoc.nix)" github:nixos/nixpkgs/89c49874fb15f4124bf71ca5f42a04f2ee5825fd#hedgedoc)^out
```

goes through successfully.

```
lrwxrwxrwx 1 jelly3781 users 58 Jun 28 09:01 result -> /nix/store/zdy3qjd3vapbmxi7vw5ayccwbpddrfp8-hedgedoc-1.9.9
```

what system are you on?
