From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-lang: init at 3.4.0
Date: Tue, 29 Apr 2025 11:21:19 +0000
Message-ID: <378105.c2838445875@nixpkgs.nixlore.dev>
In-Reply-To: <378105@nixpkgs.nixlore.dev>
References: <378105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378105#issuecomment-2838445875
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the failures on darwin are caused by the sandbox. You could try to set `__darwinAllowLocalNetworking = true;` or disable the failing tests on darwin if that is not enough.
> 

I did this, and `nixpkgs-review pr 378105` is still failing. Building the package on darwin succeeds. 
What do you think we should do next?
