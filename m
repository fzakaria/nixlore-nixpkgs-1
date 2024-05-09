From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gdal 3.8.4
Date: Thu, 09 May 2024 13:21:07 +0000
Message-ID: <302137.c2102652303@nixpkgs.nixlore.dev>
In-Reply-To: <302137@nixpkgs.nixlore.dev>
References: <302137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302137#issuecomment-2102652303
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> considering this machine is set up with bcachefs.

Yes, I was just about to ask about the filesystem. This might be the issue.
I've seen multiple gdal tests failing from time to time, but never seen the problems as you have.
