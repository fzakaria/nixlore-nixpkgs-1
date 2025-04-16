From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catboost: 1.2.7 -> 1.2.8
Date: Wed, 16 Apr 2025 13:56:55 +0000
Message-ID: <399028.c2809677513@nixpkgs.nixlore.dev>
In-Reply-To: <399028@nixpkgs.nixlore.dev>
References: <399028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399028#issuecomment-2809677513
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe try to add `openssl` to `buildInputs`.
> 
> It's already there.

Right, I missed it. I would recommend you to bisect the failure then.

Also, you can drop `libiconv` from `buildInputs` as it is unnecessary.
