From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.pyroma
Date: Sun, 05 May 2024 18:46:05 +0000
Message-ID: <303325.c2094909596@nixpkgs.nixlore.dev>
In-Reply-To: <303325@nixpkgs.nixlore.dev>
References: <303325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303325#issuecomment-2094909596
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failure happens because the package depends on distutils, which has been removed from Python 3.12 and older. Not sure if there's anything to do about this besides patching the upstream, but it relies quite heavily on distutils, so that would be quite a large task to do so.
