From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: PHP 8.3 with php-acpu
Date: Tue, 02 Jan 2024 12:11:08 +0000
Message-ID: <278243.c1873950588@nixpkgs.nixlore.dev>
In-Reply-To: <278243@nixpkgs.nixlore.dev>
References: <278243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278243#issuecomment-1873950588
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the same paths for `php-with-extensions-8.3.1.drv` and `php-apcu-5.1.22.drv`, I guess your `nixpkgs` is out of date.

You're using `apcu` 5.1.22 while I'm using 5.1.23. It's definitely `nixpkgs` that is out of date on your setup.

If you're running `23.11`, I just backported https://github.com/NixOS/nixpkgs/pull/278271 you might get it in 2~3 days.
