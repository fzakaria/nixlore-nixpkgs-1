From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg fails because LibreOffice tries to write temp file to /
Date: Thu, 17 Oct 2024 02:23:17 +0000
Message-ID: <349123.c2418356223@nixpkgs.nixlore.dev>
In-Reply-To: <349123@nixpkgs.nixlore.dev>
References: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2418356223
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We'd need to create test files or something, and they would need to be added to nixpkgs
> 
> @pyrox0 That should be no problem at all. We just add an XLS file containing `hello world` and check it in.

I'm aware of what we could do, my issue is with the constantly bloating size of the nixpkgs tarball. Anything that we add, no matter if it's used or not, is downloaded by every consumer of nixpkgs. Therefore putting testing data inside nixpkgs is not something I see as a good thing.
