From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 7.0.2 -> 7.1.0
Date: Wed, 13 Mar 2024 15:31:38 +0000
Message-ID: <295615.c1994673734@nixpkgs.nixlore.dev>
In-Reply-To: <295615@nixpkgs.nixlore.dev>
References: <295615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295615#issuecomment-1994673734
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enter the environment with nix-shell -A and run the process manually to update the lockfile then copy that new version. Nothing much smarter sadly.

IMO we should use better projects for tests. These examples are not updated very frequently.

Le 13 mars 2024 15:18:05 GMT+01:00, Noah S-C ***@***.***> a écrit :
>@layus I don't remember what the process is for updating `cpp-test-MODULE.bazel.lock` and I cant find instructions on it. 
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/295615#issuecomment-1994511695
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
