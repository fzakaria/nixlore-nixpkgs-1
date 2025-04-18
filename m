From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 20:50:28 +0000
Message-ID: <399627.c2816174958@nixpkgs.nixlore.dev>
In-Reply-To: <399627@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#issuecomment-2816174958
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Second pass.
> 
> Looks like you created broken references when refactoring the module. Are you using a language server? I will recommend `nil` just in case.
> 
> I'm now pretty confident about the livekit configuration: We pass in both the configuration and a dedicated keys file.

I am using `nil`, but it doesn't appear to work that well...
