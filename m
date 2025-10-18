From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/simplesamlphp: init
Date: Sat, 18 Oct 2025 09:34:08 +0000
Message-ID: <312251.c3418113566@nixpkgs.nixlore.dev>
In-Reply-To: <312251@nixpkgs.nixlore.dev>
References: <312251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312251#issuecomment-3418113566
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a little shocked, stumbling upon this.
> 
> This is two patch-levels **behind** 1.19.9, the final version of 1.x which was released two months **before** this PR was opened: https://github.com/simplesamlphp/simplesamlphp/releases/tag/v1.19.9
> 
> For a security-sensitive piece of software, this is frankly careless.

I'm very sorry. I packaged version of SimpleSAMLphp that was in filesender installation guide (https://github.com/filesender/filesender/blob/5c76b0b3192c0a32be406ebcb310e33ae7856444/docs/v3.0/install/index.md?plain=1#L260) and forgot to check if there were any updates available.
