From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustic: Mount command not working
Date: Thu, 05 Mar 2026 04:31:36 +0000
Message-ID: <408706.c4002119936@nixpkgs.nixlore.dev>
In-Reply-To: <408706@nixpkgs.nixlore.dev>
References: <408706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408706#issuecomment-4002119936
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time on this and enabled the mount feature on the latest version in my dev environment. But then, during my testing, I discovered that mount is broken in version 0.11.0: https://github.com/rustic-rs/rustic/pull/1685

Version 0.11.1 is coming with a fixed mount feature. Once version 0.11.1 is in nixpkgs, I will continue with enabling mount and verifying that it works.
