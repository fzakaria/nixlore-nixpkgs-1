From: "jontyms" <jontyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.9.20 -> 0.10.0
Date: Wed, 06 Dec 2023 00:56:49 +0000
Message-ID: <272126.c1841899970@nixpkgs.nixlore.dev>
In-Reply-To: <272126@nixpkgs.nixlore.dev>
References: <272126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272126#issuecomment-1841899970
X-GitHub-Login: jontyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I get a miscolored window that doesn't render text or properly display UI elements, but seems to have the correct background and react to some keyboard inputs.
> 

I deleted the files in  ```~/.config/Logseq/GPUCache``` and it started working

(I am on 0.9.20 so the bug is not related to 0.10.0)
