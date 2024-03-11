From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal ([javac] error: Source option 7 is no longer supported. Use 8 or later)
Date: Mon, 11 Mar 2024 17:25:48 +0000
Message-ID: <294940.c1989021385@nixpkgs.nixlore.dev>
In-Reply-To: <294940@nixpkgs.nixlore.dev>
References: <294940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294940#issuecomment-1989021385
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to add [this patch](https://github.com/OSGeo/gdal/commit/ca2eb4130750b0e6365f738a5f8ff77081f5c5bb)
