From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylit: init at 0.8.0
Date: Fri, 09 May 2025 21:25:21 +0000
Message-ID: <404882.c2867906591@nixpkgs.nixlore.dev>
In-Reply-To: <404882@nixpkgs.nixlore.dev>
References: <404882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404882#issuecomment-2867906591
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash mismatch on darwin: 

```
error: hash mismatch in fixed-output derivation '/nix/store/dr7ag67aprm84x3fmgkw8zq0wzpnsgnr-source.drv':
         specified: sha256-kXiWRRccv3ZI0v6efJRLYJ2Swx60W3QUtM1AEF6IMpo=
            got:    sha256-hIMG9L5Db5g1nxvTBuib+VBT7c/OjB4L8Umadut8eXs=
```

otherwise LGTM.
