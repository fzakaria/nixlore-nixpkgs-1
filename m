From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Mon, 26 Aug 2024 01:30:46 +0000
Message-ID: <305891.c2309127465@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2309127465
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think one of the issues with `Bluetooth: hci0: No support for _PRR ACPI method` we're solved by downgrading to revision `56aeedf456e676d46af2595c3f66de9cf95f2cdd`. Can you give that a go @luochen1990 ?我认为蓝牙的问题之一`：hci0：不支持 _PRR ACPI 方法`，我们通过降级到修订版 `56aeedf456e676d46af2595c3f66de9cf95f2cdd` 来解决。你能试一试吗@luochen1990 ？

I'm on `5041afcd2b075aad48f4336668b129cd318edc8b` (which includes `56aeedf456e676d46af2595c3f66de9cf95f2cdd`) and it is now working, not sure what fixed that.
