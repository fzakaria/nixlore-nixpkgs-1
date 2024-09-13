From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expand-response-params: Fix windows build
Date: Fri, 13 Sep 2024 15:15:30 +0000
Message-ID: <341299.c2349196787@nixpkgs.nixlore.dev>
In-Reply-To: <341299@nixpkgs.nixlore.dev>
References: <341299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341299#issuecomment-2349196787
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mass-rebuild because 
![image](https://github.com/user-attachments/assets/d1e12430-e06d-4849-a917-6f6465ef60cd)


Which is okay because `-x` in  https://github.com/NixOS/nixpkgs/blob/01f064c99c792715054dc7a70e4c1626dbbec0c3/pkgs/build-support/wrapper-common/utils.bash#L128 
fails if `""`
```
$ test -x ""
$ echo $?
1
```
