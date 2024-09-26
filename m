From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: do not allow webkitgtk for now
Date: Thu, 26 Sep 2024 15:01:07 +0000
Message-ID: <344631.c2377227073@nixpkgs.nixlore.dev>
In-Reply-To: <344631@nixpkgs.nixlore.dev>
References: <344631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344631#issuecomment-2377227073
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. Since they are still investigating the bug, let's take it as false by default.

I tested `M-x xwidget-webkit-browse-url` using the pgtk variants of both Emacs 29.4 and 30.0.91 and found no issues with the former version of Emacs, only the latter. So I added a check for Emacs < 30 per and retargeted the `master` branch per @jian-lin's suggestions.
