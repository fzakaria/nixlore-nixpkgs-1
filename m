From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Fri, 17 May 2024 20:59:39 +0000
Message-ID: <305891.c2118376699@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2118376699
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one of the issues with `Bluetooth: hci0: No support for _PRR ACPI method` we're solved by downgrading to revision `56aeedf456e676d46af2595c3f66de9cf95f2cdd`. Can you give that a go @luochen1990 ?
