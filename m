From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `lib.fileset.optional :: Bool -> FileSet -> FileSet`
Date: Fri, 10 Nov 2023 19:37:47 +0000
Message-ID: <266106.c1806331439@nixpkgs.nixlore.dev>
In-Reply-To: <266106@nixpkgs.nixlore.dev>
References: <266106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266106#issuecomment-1806331439
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I have also played around with the thought of implicitly coercing lists of filesets to their union, which would remove the need for that.

I'd like that.  I didn't even realise that individual paths are coerced, but lists aren't — that's counterintuitive to me.
