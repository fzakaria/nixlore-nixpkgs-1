From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got-unwrapped: init at 0.100; got: wrap got-unwrapped with ssh
Date: Tue, 25 Jun 2024 20:01:37 +0000
Message-ID: <322202.r2139740083@nixpkgs.nixlore.dev>
In-Reply-To: <322202@nixpkgs.nixlore.dev>
References: <322202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322202#pullrequestreview-2139740083
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since you're also overridding `GOT_TAG_PATH_SSH_KEYGEN` could you patch its use to `execvp` as well.

And similarly there is occurence for `/usr/bin/signify` (and `/usr/bin/vi`). Maybe we can patch that (those) too ?

Thanks!
