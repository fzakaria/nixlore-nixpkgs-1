From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: split into two sections
Date: Thu, 17 Jul 2025 15:51:08 +0000
Message-ID: <425516.r3030109071@nixpkgs.nixlore.dev>
In-Reply-To: <425516@nixpkgs.nixlore.dev>
References: <425516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425516#pullrequestreview-3030109071
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I encourage this restricted incremental approach. It's non-intuitively a quicker way of achieving the end goal, and allows the review to focus on each separate change.

I'm also in favor of structuring the checkboxes in a hierarchy of importance. It can be further improved once merged, since it will receive attention. :+1:

w.r.t. the UI/UX concern in https://github.com/NixOS/nixpkgs/pull/425516#issuecomment-3079184819: this is pre-existing problem and should not IMO block this PR. The fix could be to consolidate the template checkboxes, or split the template into multiple and more targeted templates, or to somehow expand the default GH text input height, or convert the template to yaml where a proper form can be defined (this is supported for issues at least, i don't know about PRs) or a CI check which requires you to remove some magic string in a comment at the bottom or tick some checkbox. But this is out of scope for this PR. :+1:

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
