From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache-directory-studio unable to run
Date: Sat, 10 Aug 2024 07:17:48 +0000
Message-ID: <333377.c2279935976@nixpkgs.nixlore.dev>
In-Reply-To: <333377@nixpkgs.nixlore.dev>
References: <333377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333377#issuecomment-2279935976
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at upgrading swt, but got stuck.

We can add swt and glib and use a/the wrapper to create the temporary directory. But other programs using swt will still have the bug.
