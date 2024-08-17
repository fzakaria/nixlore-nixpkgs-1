From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: recommend & redirect to pkgs/by-name in versioning section
Date: Sat, 17 Aug 2024 23:44:45 +0000
Message-ID: <334413.c2295030469@nixpkgs.nixlore.dev>
In-Reply-To: <334413@nixpkgs.nixlore.dev>
References: <334413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334413#issuecomment-2295030469
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which will not work if you also have to make directories refer to each other, and that is not allowed?

Yes, relative paths are not a stable interface across package dirs.

***

It's also generally problematic to repeat yourself, so we shouldn't recommend that either. We should generally not recommend bad practices.

Given that there isn't one best way to do this, I don't think this document should be setting rules on where files should be located. The rules on the attr name should remain though.
