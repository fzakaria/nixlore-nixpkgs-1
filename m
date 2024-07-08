From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viu: 1.4.0 -> 1.5.0; orphan
Date: Mon, 08 Jul 2024 16:47:00 +0000
Message-ID: <269170.c2214675938@nixpkgs.nixlore.dev>
In-Reply-To: <269170@nixpkgs.nixlore.dev>
References: <269170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269170#issuecomment-2214675938
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the cause of buffer overflow is that I turned on `withSixel` by default, though I couldn't reproduce that on my terminal (foot). I'm turning that off.

I adopted the package because I was using a terminal file manager that depends on it. Since I'm not using that file manager any more, I'm removing myself from the maintainers
