From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foundry: init at nightly-deb31169
Date: Sat, 08 Jun 2024 01:42:57 +0000
Message-ID: <284414.c2155749451@nixpkgs.nixlore.dev>
In-Reply-To: <284414@nixpkgs.nixlore.dev>
References: <284414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284414#issuecomment-2155749451
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 284414` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- foundry
```
source> trying https://github.com/foundry-rs/foundry/archive/nightly-deb3116955eea4333f9e4e4516104be4182e9ee2.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source>   0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (56) The requested URL returned error: 404
source> error: cannot download source from any mirror
```
