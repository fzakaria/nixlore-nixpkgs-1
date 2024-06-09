From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add "/run/opengl-driver" to jellyfin runtimeDeps
Date: Sun, 09 Jun 2024 13:30:05 +0000
Message-ID: <315415.c2156607492@nixpkgs.nixlore.dev>
In-Reply-To: <315415@nixpkgs.nixlore.dev>
References: <315415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315415#issuecomment-2156607492
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RyanGibb please don't create comments on closed unrelated PRs that should have been a separate issue.

Those "C"VEs don't appear particularly critical to me; not to the degree that I think would warrant any sort of immediate response. There are barely any details on these however, so judging this is near impossible. If there was a vuln that'd allow arbitrary code execution, that would be the point where I'd draw the line to mark it as vulnerable and therefore disable it in ffmpeg.

Of course Intel recommends switching to oneVPL. They only care about selling new CPUs/GPUs and don't have much regard for distros who need to care about their users rather than Intel's profits.

FWIW, they've deprecated intel-media-sdk. I think we should keep it enabled in ffmpeg until supporting it is unattainable.

As for supporting older GPUs via oneVPL: I don't care whether we do intel-media-sdk via oneVPL or the other way around. It appears you always still need intel-media-sdk in the loop though. Patches welcome.
