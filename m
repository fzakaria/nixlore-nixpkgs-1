From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nix: convert buildMachines to an attrset to allow overriding
Date: Fri, 21 Jun 2024 16:24:16 +0000
Message-ID: <321305.c2183060836@nixpkgs.nixlore.dev>
In-Reply-To: <321305@nixpkgs.nixlore.dev>
References: <321305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321305#issuecomment-2183060836
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, it's just sad to have to copy all the options into my own config and keep them in sync.

I agree, but it's a bit of an obscure usecase, and requiring everyone to update their builder config just for this is a hard sell.
