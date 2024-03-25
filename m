From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: 29.2 -> 29.3
Date: Mon, 25 Mar 2024 13:27:14 +0000
Message-ID: <298664.c2018007879@nixpkgs.nixlore.dev>
In-Reply-To: <298664@nixpkgs.nixlore.dev>
References: <298664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298664#issuecomment-2018007879
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the "patch emacs" option, [I believe it will be hard](https://list.orgmode.org/87o7b3eczr.fsf@bzg.fr/T/#t):

> The fix for LaTeX evaluation requires Emacs 29.3 and will not work for
> the earlier Emacs versions. If upgrading Emacs is not viable, as a
> workaround, you can set `org-preview-latex-default-process' to 'verbatim
> - this will disable LaTeX previews and avoid the vulnerability.

This is not merely Emacs 28, but Org Mode too.
