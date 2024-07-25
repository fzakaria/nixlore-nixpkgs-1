From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Thu, 25 Jul 2024 17:09:06 +0000
Message-ID: <328422.c2251003009@nixpkgs.nixlore.dev>
In-Reply-To: <328422@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#issuecomment-2251003009
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, dropping the dropping of `-lm` for now, I'm getting to the bottom of it but it should probably be a separate PR anyway. I originally dropped it because Clang complains about it but since we're disabling warnings already anyway...

I'll squash everything if this is finally ready for merge. I'm not sure fixup commits are actually at all helpful for GitHub's review UI compared to force pushes?
