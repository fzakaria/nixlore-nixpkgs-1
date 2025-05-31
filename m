From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 23:37:13 +0000
Message-ID: <379731.c2925992157@nixpkgs.nixlore.dev>
In-Reply-To: <379731@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#issuecomment-2925992157
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to mention #387072 here - a lot of this review has been on very small stylistic changes. The point of a formatter is to *prevent* reviews on stuff like whitespace. No PR is perfect, but the requested changes are increasingly becoming minor nitpicks, which I think worsens the contributor experience. Much of this review has also been done in multiple stages, which unnecessarily draws out the process for the contributor. I recommend this article on [review antipatterns](https://www.chiark.greenend.org.uk/~sgtatham/quasiblog/code-review-antipatterns) - it helps me a lot when I'm reviewing something.

No ill will to the reviewers - code review is hard. I just don't think 82 comments should be the norm on every single nixpkgs PR - it scares off new contributors and gives nixpkgs a reputation for bikeshedding.
