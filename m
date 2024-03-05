From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Tue, 05 Mar 2024 21:38:16 +0000
Message-ID: <289701.c1979679688@nixpkgs.nixlore.dev>
In-Reply-To: <289701@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#issuecomment-1979679688
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it seems that this version of `logiops` really does have some kind of bug in it; I don't have any peripherals connected (not that it should matter) and it's fully pinning one of my CPU cores. :/ Not really sure what to do about this

![image](https://github.com/NixOS/nixpkgs/assets/48545987/69defacc-7619-408f-92a0-c05d314f2372)
![image](https://github.com/NixOS/nixpkgs/assets/48545987/57c0c0fc-82d6-42df-b7d0-1cfb17e71dc0)
