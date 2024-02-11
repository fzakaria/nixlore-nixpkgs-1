From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-azure-dcap-client: fix `gcc-13` build failure
Date: Sun, 11 Feb 2024 17:11:10 +0000
Message-ID: <287891.c1937812113@nixpkgs.nixlore.dev>
In-Reply-To: <287891@nixpkgs.nixlore.dev>
References: <287891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287891#issuecomment-1937812113
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why it works for me locally:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/287891/merge#sgx-azure-dcap-client && echo ok
ok
```

File/header patch addressed was expected to fix it. Cound it be th`t ofborg did not actually apply the branch when did a build?
