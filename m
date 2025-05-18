From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: bump elisp packages
Date: Sun, 18 May 2025 01:46:28 +0000
Message-ID: <408058.c2888701229@nixpkgs.nixlore.dev>
In-Reply-To: <408058@nixpkgs.nixlore.dev>
References: <408058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408058#issuecomment-2888701229
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the stgit package remain at the last known good version, then?

Compared with reverting the bump for stgit, I think it is easier to add a patch for that stgit issue.  However, I prefer leaving stgit borken until affected users open an issue.  Feel free to open a PR to add that patch if you want.
