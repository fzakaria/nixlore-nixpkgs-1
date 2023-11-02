From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsnes: amend fortify3 patch and fix initialization
Date: Thu, 02 Nov 2023 19:28:19 +0000
Message-ID: <265039.c1791423451@nixpkgs.nixlore.dev>
In-Reply-To: <265039@nixpkgs.nixlore.dev>
References: <265039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265039#issuecomment-1791423451
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your input. I've been thinking that a discussion about this on Discourse could be quite healthy. Different classes of contribution do call for different time frames to respond. Module additions, version bumps, major package changes, or small amends/fixups such as this pull are examples of changes that call for different review time frames. ZHF, staging(-next), and whether the fix is blocking other things are also a major modifiers to consider. Some may think any wait time may kill momentum, and an other problem I also see with such wait times is that a committer may review a PR and say "LGTM" before the time window has passed, then forget to come back later and merge it, seeing as we do not have a reminder bot configured. 

I just had to talk myself into thinking fixups are fine to merge swiftly
