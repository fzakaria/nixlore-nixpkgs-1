From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: init at 1.3.0
Date: Sun, 07 Jan 2024 16:40:24 +0000
Message-ID: <272264.c1880108256@nixpkgs.nixlore.dev>
In-Reply-To: <272264@nixpkgs.nixlore.dev>
References: <272264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272264#issuecomment-1880108256
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onemoresuza Thanks for your review. I just updated the license.

Concerning adding `ip46tables` to `reaction`'s `PATH`, I carefully read your proposal, thanks. I prefer managing this on the reaction module (I'll make the PR when I'll have this merged), even if the overhead is minimal, I prefer not wrapping the reaction binary.
