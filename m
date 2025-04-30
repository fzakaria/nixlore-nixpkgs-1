From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Wed, 30 Apr 2025 07:29:11 +0000
Message-ID: <401798.c2841066617@nixpkgs.nixlore.dev>
In-Reply-To: <401798@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#issuecomment-2841066617
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Second pass.
> 
> This time looking more into the design of the options with more focus on the proper defaults, descriptions, and helpful references.
> 
> Now wondering how hard it would be to set up a NixOS VM test to make this whole beast testable to some degree. It should at least start up, do its migrations, and some endpoints should be reachable with curl or any other http client. The icky part is probably garage (or minio) for S3, but we do have tests for both that you could steal from.

I think a ickier part is the OIDC, because Docs needs OIDC to run.
