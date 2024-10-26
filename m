From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure on `staging-next`: `virtualboxHardened`
Date: Sat, 26 Oct 2024 19:47:44 +0000
Message-ID: <351413.c2439717100@nixpkgs.nixlore.dev>
In-Reply-To: <351413@nixpkgs.nixlore.dev>
References: <351413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351413#issuecomment-2439717100
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `os2.h` file comes from the `open-watcom-bin` package. For some reason the header file is not installed anymore. @blitz (maintainer of the `open-watcom-bin`) do you have any insights on what might be happening here? 

Also note that the same compile error was mentioned in https://github.com/NixOS/nixpkgs/issues/300483.
