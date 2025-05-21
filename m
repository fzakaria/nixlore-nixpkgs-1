From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libfaketime: Cannot find glibc 2.38
Date: Wed, 21 May 2025 10:23:41 +0000
Message-ID: <409351.c2897429587@nixpkgs.nixlore.dev>
In-Reply-To: <409351@nixpkgs.nixlore.dev>
References: <409351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409351#issuecomment-2897429587
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is just what happens when mixing libraries and programs built with different glibc. It's a general problem and not something that can be fixed in nixpkgs.

Try using 'date' from the same nixpkgs version as you get libfaketime from, instead of the 'date' program from debian.
