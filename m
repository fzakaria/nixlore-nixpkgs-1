From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Tue, 26 Mar 2024 17:41:28 +0000
Message-ID: <296679.c2021083495@nixpkgs.nixlore.dev>
In-Reply-To: <296679@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#issuecomment-2021083495
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Casey Link ***@***.***> writes:

> Running locally (with the `...` fix) I am getting:
>
> ```
>        Failed assertions:
>        - Exactly one of users.users.ocis.isSystemUser and users.users.ocis.isNormalUser must be set.
>        ```

Thanks! I set `isSystemUser=true` but doesn't appear to work. Doesn't
help the fact that my machine is slow and network is even slower and
unreliable to run `nixpkgs-review`.

Its a bit of work, but I am happy to keep fixing anything that you or
others may find, this is among my very first module PRs so having to fix
fair bit.
--
