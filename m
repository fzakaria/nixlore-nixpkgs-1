From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Thu, 05 Sep 2024 00:42:38 +0000
Message-ID: <337109.c2330384120@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#issuecomment-2330384120
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if your goal truely is to have the basics of the module included in nixpkgs faster, rather than focusing on the few blockers on the rest of it, that's fine! it's always nice to get stuff started and to get more work included. it's just how you went about it and the reactions to others questions and suggestions that are frustrating, you haven't said anything on why my work isn't reusable here or how it wouldnt simplify the work for all of us ( you, me, reviewers ). I'd like to hear your reasoning etc

Because by the time I saw it a majority of it is already implemented, I'm not sure about the hardening still I would have to do a lot of testing to see if it even works well enough to include without breaking features in unexpected ways. Also are you sure you can still have an undeclarative setup if thats what the user desires or is that impossible with your pr? Can you blame me for thinking your pr was dead, there was over a month with no comments or new pushes?
