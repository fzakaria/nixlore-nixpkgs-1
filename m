From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg-headless
Date: Wed, 15 Jan 2025 02:57:33 +0000
Message-ID: <372254.c2591535668@nixpkgs.nixlore.dev>
In-Reply-To: <372254@nixpkgs.nixlore.dev>
References: <372254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372254#issuecomment-2591535668
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu thanks for your input and apologies for the noise -- this resolved itself. I was also unsure why ffmpeg was building but struggled to search for the hydra build related to the nixpkgs commit I was on at the time.

For future reference, is there a reliable way to check why a usually-cached package is needing to build locally? E.g. a command that outputs that derivation's dependents?

Thanks again.
