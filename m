From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: allow passing diskSize...
Date: Mon, 13 Oct 2025 09:56:18 +0000
Message-ID: <349624.c3396716336@nixpkgs.nixlore.dev>
In-Reply-To: <349624@nixpkgs.nixlore.dev>
References: <349624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349624#issuecomment-3396716336
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For my own understanding, could you explain how to run the tests?

I tried:

```bash
git clone https://github.com/NixOS/nixpkgs
cd nixpkgs

nix run 'nixpkgs#nixpkgs-review' pr --sandbox 349624
```

I can see that it is preparing the env, but I do not understand how to run all tests or just one in the new env.

Thanks
