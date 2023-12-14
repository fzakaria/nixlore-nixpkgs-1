From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2modman: update electron version
Date: Thu, 14 Dec 2023 23:22:42 +0000
Message-ID: <273455.c1856937461@nixpkgs.nixlore.dev>
In-Reply-To: <273455@nixpkgs.nixlore.dev>
References: <273455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273455#issuecomment-1856937461
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Has the convention for mainProgram been changed to always set it?
> 
> Yes due to `lib.getExe` no longer making assumptions based on `pname`

Makes sense, previously I was told to not set it if it was equal to pname, but with getExe that makes sense
