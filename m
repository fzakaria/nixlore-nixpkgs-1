From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Wed, 10 Apr 2024 13:52:29 +0000
Message-ID: <288644.c2047610783@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-2047610783
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ah, I see request for hipblaslt added in #197885. Should we aim to release this without zluda_blaslt for now and patch it in once it's available?
> 
> If some non-trivial part of zluda is usable without hipblaslt we should release it. We can update update the comment with a link to the issue(s)

Modified comment to point at the issue, or specifically your comment there. It's a bit weird one to follow as it's a long-running issue that's not closed when the package is implemented, but it's still closest there is so should be ok.

Based on the earlier message by @deftdawg this does seem to already provide enough functionality to work in Blender for example. Sounds like value to me :) Main risk I can see is that some users might be confused or make wrong assumptions about zluda due to the blaslt not being there, but as you said it's likely better to release as it provides value already.
