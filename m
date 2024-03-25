From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: extend k3s module
Date: Mon, 25 Mar 2024 18:22:54 +0000
Message-ID: <275180.c2018635519@nixpkgs.nixlore.dev>
In-Reply-To: <275180@nixpkgs.nixlore.dev>
References: <275180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275180#issuecomment-2018635519
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yajo can you merge this or is there anything missing?

To clarify. From the `gray check` in his approval, it's possible to infer `yajo` is not a commiter *yet*, for a commiter it would be green. So, he cannot merge this. In practice, reviewers do triage work for commiters. Commiters look for reviewed PRs to commit.

I'm currently a commiter. And I could indeed merge your PR. But I have not reviewed it myself. And I can't do it right now.
I'm doing other things. I just did some upkeep for K3s and Etcd, for example. That is time sensitive. A release is happening soon. And other things. And I don't commit what I haven't analyzed. But any other commiter can over take this. Mic92 for example, is a commiter too. And also a K3s maintainer. But I suppose, as he is not answering your calls, he might be busy too.
The delay is a consequence of our limited resources (as always in everything).

In case you are wondering, there's a thread on becoming a commiter here: `https://github.com/NixOS/nixpkgs/issues/50105`
It's basically necessary to have a significant amount of contributions, understand the release process, be decent at Nix. It's not hard. Many people apply but it is never enough people in the sense that **the needs are endless**.

The roles of reviewers, maintainers and committers are open to anyone to apply for. If no one is answering your call, it's just a matter of people not being available. Which can be frustrating. I know. I'm sorry for that.

I cannot promise you that I will review/merge your PR soon. Because I do have other priority things that I need to do first. As I said before. Anyway, eventually someone will merge, or you'll get more feedback. I suggest you don't worry about it.

Also, you can use your PR in your host either by cherry-picking it or through an overlay or just swapping the nixos module. So you can benefit from your improvement while people here at nixpkgs are still busy. (I do that myself. In fact, everyone here does that.)

If you feel the pace is slow, consider joining in the upkeep of K3s or anything you are interested in, it might speed things a bit on the topics you are interested. In the sense that it is less work for others, so they become more available. But it's hard to predict what happens, right?

Best regards.
