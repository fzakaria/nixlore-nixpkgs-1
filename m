From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/macos-builder: prevents other modules from depending on stateVersion
Date: Mon, 08 Jul 2024 20:30:59 +0000
Message-ID: <325610.c2215223190@nixpkgs.nixlore.dev>
In-Reply-To: <325610@nixpkgs.nixlore.dev>
References: <325610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325610#issuecomment-2215223190
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in #207958 
@roberth, do you recall the rationale for making the macos builder *require* that there is no dependency on `stateVersion` ?  This is documented in neither the PR discussion, nor the commit message, as far as I can tell.

Otherwise, I'll go forward and submit a PR removing this.
