From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache-directory-studio unable to run
Date: Thu, 12 Sep 2024 14:45:45 +0000
Message-ID: <333377.c2346507334@nixpkgs.nixlore.dev>
In-Reply-To: <333377@nixpkgs.nixlore.dev>
References: <333377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333377#issuecomment-2346507334
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Creating a wrapper would do the trick, isn't it ?

Yes.

>I am thinking about creating a local `apache-directory-studio` with a wrapper.

What? Where? Just create the directory `/tmp/SWT-GDBusServer/` and it'll work.
