From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] electron_{33,34}: fix build by adding patch to use adler2 lib
Date: Sun, 06 Apr 2025 20:10:31 +0000
Message-ID: <396606.c2781628849@nixpkgs.nixlore.dev>
In-Reply-To: <396606@nixpkgs.nixlore.dev>
References: <396606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396606#issuecomment-2781628849
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force pushed to your branch, moved the patch out of chromium into electron and fixed a small typo (_way_ vs _was_).
Kept everything else like the comment, patch name and commit message the same.

I might end up moving more conditionals and patches out of the chromium derivation into electron-source in the future in hopes that this makes the chromium derivation less of a mess and life easier for me.
Hopefully this also enables me to keep my involvement in electron at the absolute minimum.
