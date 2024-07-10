From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 20:07:28 +0000
Message-ID: <325926.c2221339333@nixpkgs.nixlore.dev>
In-Reply-To: <325926@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#issuecomment-2221339333
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would Hydra be ok with use of an alias in-tree? Or what did you have in mind? If we want that to the eventual end-state, we shouldn't include my `tree-wide` rename and leave everything as `libkrb5`. Anything that actually needs the executables already depends on `krb5`.
