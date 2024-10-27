From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/send: init
Date: Sun, 27 Oct 2024 16:25:28 +0000
Message-ID: <351255.c2440087202@nixpkgs.nixlore.dev>
In-Reply-To: <351255@nixpkgs.nixlore.dev>
References: <351255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351255#issuecomment-2440087202
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't say I had heard about this `send` before, but the module looks nice!
> 
> systemd hardening, DynamicUser, systemd-credentials, not inherently any secrets in the store 👍
> 
> Is just "send" an appropriate package name, tough? Do other distributions also simply call it "send"?

I have searched the entire `nixpkgs` and found no conflicting modules or package names.
I agree with you that `Send` sounds a bit too common, but it is indeed the name upstream
