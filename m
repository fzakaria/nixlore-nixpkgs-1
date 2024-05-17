From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yoink: init at 0.5.0
Date: Fri, 17 May 2024 23:46:23 +0000
Message-ID: <312119.c2118497977@nixpkgs.nixlore.dev>
In-Reply-To: <312119@nixpkgs.nixlore.dev>
References: <312119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312119#issuecomment-2118497977
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git rebase -i` should give open an editor window:

* delete the lines you don't want to include (merge commits should be dropped)
* keep the lines you do want to include (the two commits you intend to keep)
* reorder the lines to reorder the commits. the first commit is at the top.
* replace "pick" with "s" or "squash" to squash the commit into the previous line (this is useful for if you have changes across multiple commits that you want to combine into one big commit)
* then save and exit the editor

A more detailed guide is available at https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History
