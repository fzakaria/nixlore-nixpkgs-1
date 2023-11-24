From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bat
Date: Fri, 24 Nov 2023 14:54:31 +0000
Message-ID: <269631.c1825783553@nixpkgs.nixlore.dev>
In-Reply-To: <269631@nixpkgs.nixlore.dev>
References: <269631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269631#issuecomment-1825783553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have to create the dataset with the `utf8only` (or alternatively `normalization`) property enabled.

I have that and normalization set to formD.

> Also you might need to have `/tmp` be in the same dataset instead of a `tmpfs`.

I think I grabbed the one machine where I have this as the others have to little RAM. Good catch.



> Ideally, we should disable this test for everyone since the choice of the filesystem is orthogonal to whether it's Darwin or NixOS or whatever.

Yeah, thanks for the explanations! Then we just disable it for everyone and be done with it.
