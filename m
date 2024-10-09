From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chrony: 4.5 -> 4.6.1; move to by-name
Date: Wed, 09 Oct 2024 19:41:09 +0000
Message-ID: <346858.c2403295897@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858#issuecomment-2403295897
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vifino Ah I see, thanks for the clarification, and sorry for the misinterpretation, @fpletz! 

I do think there is a case to be made for granular commits to a degree, not just for the sake reviews, but also history, as it makes reverting, bisecting and blaming nicer (could use [`.git-blame-ignore-revs`](https://docs.github.com/en/repositories/working-with-files/using-files/viewing-a-file#ignore-commits-in-the-blame-view)). So I think it's best to get into the habit of committing often, because it's easy to squash multiple commits together. Going the other way is hard, so I wouldn't want to impose that if it's not too beneficial.

Sounds like we need to clarify the guidelines on this to hint at the right balance :)

Edit: https://github.com/NixOS/nixpkgs/issues/347586
