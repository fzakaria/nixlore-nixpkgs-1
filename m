From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: Improve performance
Date: Tue, 14 Nov 2023 14:00:50 +0000
Message-ID: <267309.c1810258788@nixpkgs.nixlore.dev>
In-Reply-To: <267309@nixpkgs.nixlore.dev>
References: <267309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267309#issuecomment-1810258788
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Round 1 maybe incorrect, will see after the `enable checkMeta` is evalled
![image](https://github.com/NixOS/nixpkgs/assets/56650223/ee65f6c2-cec1-441d-bcb1-2b5c202ef9d1)



Yep it was incorrect the following is with checkMeta and compared against master so i will check the checkMeta performance before this PR in a [another PR](https://github.com/NixOS/nixpkgs/pull/267497)

![image](https://github.com/NixOS/nixpkgs/assets/56650223/b5111cee-ba6b-4d19-912e-3e90fb2dfc68)

before this pr
![image](https://github.com/NixOS/nixpkgs/assets/56650223/ade04b52-7f44-479f-b082-d11c683da54a)
