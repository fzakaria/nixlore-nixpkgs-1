From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Sun, 03 Aug 2025 01:11:27 +0000
Message-ID: <423262.c3146893670@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3146893670
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> git official documentation is _VERY DENSE_ in its terminologies sometimes. _"filter blob"_[git-clone](https://git-scm.com/docs/git-clone#Documentation/git-clone.txt---filterfilter-spec) and [git-rev-list](https://git-scm.com/docs/git-rev-list#Documentation/git-rev-list.txt---filterfilter-spec) lol, never specifies what kind of blobs it's talking about.

"blobs" here means "file contents". It's specified in the docs.

>  For example, `--filter=blob:none` will filter out all blobs (file contents) until needed by Git.

See https://git-scm.com/book/en/v2/Git-Internals-Git-Objects#_tree_objects for more context:

> Git stores content in a manner similar to a UNIX filesystem, but a bit simplified. All the content is stored as tree and blob objects, with trees corresponding to UNIX directory entries and blobs corresponding more or less to inodes or file contents. A single tree object contains one or more entries, each of which is the SHA-1 hash of a blob or subtree with its associated mode, type, and filename.
