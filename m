From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcat: init at 0.2.8
Date: Mon, 28 Apr 2025 17:49:38 +0000
Message-ID: <402539.c2836029617@nixpkgs.nixlore.dev>
In-Reply-To: <402539@nixpkgs.nixlore.dev>
References: <402539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402539#issuecomment-2836029617
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whats the other option ?

An approach is making the dep optional and configurable. Another approach is patching the code to remove the download function and just throwing and error. Not sure how we can make it a good UX. Downloading Chromium itself sounds bad to me.

> But it's a design decision from mcat, so users should be aware before installing I think ?

If mcat.nvim is packaged and mcat is a dep. Then Chromium is also a dep. This would be a big surprise... Someone who just wants to show images in nvim gets Chromium....

> Do you mean like applying a git patch ?

Yep, this is what I mean.
