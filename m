From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zim: 0.75.1 -> 0.75.2
Date: Thu, 16 Nov 2023 16:29:54 +0000
Message-ID: <267719.c1814801700@nixpkgs.nixlore.dev>
In-Reply-To: <267719@nixpkgs.nixlore.dev>
References: <267719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267719#issuecomment-1814801700
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please add a `mainProgram` to the meta? That would be very helpful too. From there, LGTM.
```
mainProgram = "zim";
```
