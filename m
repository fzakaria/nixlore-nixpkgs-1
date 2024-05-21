From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] The Great JDK Exorcism
Date: Tue, 21 May 2024 05:45:09 +0000
Message-ID: <310466.c2121787854@nixpkgs.nixlore.dev>
In-Reply-To: <310466@nixpkgs.nixlore.dev>
References: <310466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310466#issuecomment-2121787854
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't read the changes in this PR yet. But I wanted to comment on the bootstrap subject.

Guix is known for it's uncompromising bootstrapping conducts, and indeed they bootstrap all the way from java compilers written in c/c++, to modern java compilers.

Here are the relevant sources from their Git repository:

- https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/java-bootstrap.scm
- https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/java.scm
