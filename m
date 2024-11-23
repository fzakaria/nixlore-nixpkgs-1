From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeshow: init at 1.2.1
Date: Sat, 23 Nov 2024 04:01:58 +0000
Message-ID: <332658.r2456253930@nixpkgs.nixlore.dev>
In-Reply-To: <332658@nixpkgs.nixlore.dev>
References: <332658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332658#pullrequestreview-2456253930
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I maintain my original review; I'd rather not have more `sourceProvenance = binaryNativeCode` FOSS apps in Nixpkgs. I'm sure this could become a source build. The [Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#language-javascript) has a pretty good section on JS apps, and there are a few examples of similar GUI packages in the tree.

Once more, while I'm confident that you can turn this into a source build, if it proves too difficult or overly time-consuming, then feel free to reply as such and disregard this comment.
