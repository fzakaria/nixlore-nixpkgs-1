From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got-unwrapped: init at 0.100; got: wrap got-unwrapped with ssh
Date: Tue, 25 Jun 2024 18:36:19 +0000
Message-ID: <322202.c2189703296@nixpkgs.nixlore.dev>
In-Reply-To: <322202@nixpkgs.nixlore.dev>
References: <322202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322202#issuecomment-2189703296
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The more I go over this, the more I'm beginning to understand, and starting to really liking the change, @eclairevoyant, very well done!

Prior to review just a minor question more out of interest than anything else:
What is the motivation / pro / con for patching the source over using `substituteInPlace` in `package.nix` to replace `execv(GOT_DIAL_PATH_SSH` with `execvp(GOT_DIAL_PATH_SSH` in `lib/dial.c`?
