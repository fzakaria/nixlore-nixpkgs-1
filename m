From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: enable ROCm support
Date: Wed, 21 Aug 2024 07:47:30 +0000
Message-ID: <296468.c2301372932@nixpkgs.nixlore.dev>
In-Reply-To: <296468@nixpkgs.nixlore.dev>
References: <296468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296468#issuecomment-2301372932
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, after a lot of trouble shooting this actually isn't fixed. 
I still have to do the following in nixpkgs to get gpu support
```bash
nix-build --arg config '{ rocmSupport = true; }' -A btop
```

There are no options in nix to enable this or not, so this should still be open.
