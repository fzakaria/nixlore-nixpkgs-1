From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildLinux: allow changing the pname
Date: Thu, 30 May 2024 02:24:09 +0000
Message-ID: <315701.c2138555883@nixpkgs.nixlore.dev>
In-Reply-To: <315701@nixpkgs.nixlore.dev>
References: <315701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315701#issuecomment-2138555883
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did actually consider putting pname before version but the reason I didn't is that pname isn't really important while the version has important implications within the Linux kernel drv.
