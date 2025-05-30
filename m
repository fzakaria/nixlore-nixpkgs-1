From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 30 May 2025 09:10:30 +0000
Message-ID: <385143.c2921727527@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2921727527
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the risks, but I feel like they are blown out of proportion. My own sense is that we will get at most 10 users of this feature in the next release cycle. We won't see any difference in quality of the packages because people still have to learn to patch them after 2 weeks. The impact scope is limited because this feature is behind a flag. Which also help redirect users back to @Ekleog if they are having any issues.

So how do we find out who is right or wrong?

That's what I mean by hypothetical, it's the nature of the argument. I don't mean to disparage you. I believe you are being truthful and basing your own asseement based on your extensive personal experience. At the same time, nobody's future prediction are 100% accurate. That's why I am asking if @winterqt (but this also applies to you), if you are really sure. Especially since this is coming in so late in the PR.

Another approach could be to say; since there was an issue with the process and this was found out late, we will let the experiment run behind an experimental flag. Note all the objections, and then re-assess at the next NixOS release how things are going. And then you'll have the pleasure to tell me I was wrong :-). That would feel more fair and collaborative to me.
