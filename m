From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: docfd
Date: Wed, 24 Jan 2024 12:52:43 +0000
Message-ID: <283503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283503
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

>  TUI multiline fuzzy document finder

The author also describes it quite well in [this reddit comment](https://www.reddit.com/r/commandline/comments/19cymd0/docfd_200_tui_multiline_fuzzy_document_finder/kj498mb/):

> TLDR: interactive grep, but word/token/phrase based rather than regex and line based, so you can search across multiple lines. Or in another sense, Recoll but TUI.
>
> It aims to provide a good UX via text editor and PDF viewer integration. For instance, if the file is a text file, then Docfd opens the file at first line of search result for the following editors:
>
>     nano
>     nvim/vim/vi
>     kak
>     hx
>     emacs
>     micro
>
> If the file is a PDF file, then Docfd opens the file at first page of the search result and starts a text search of the most unique word of the matched phrase within the same page for the following viewers:
>
>     okular
>     evince
>     xreader
>     atril
>
> Mainy intended use case would be navigating directories of notes and PDFs. I use it a lot right now to go through huge PDFs.

**Metadata**

* homepage URL: https://github.com/darrenldl/docfd
* source URL: https://github.com/darrenldl/docfd/releases
* license: mit
* platforms: linux

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283503
