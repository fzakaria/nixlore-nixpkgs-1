From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cosmic-comp: remove useXWayland option"
Date: Tue, 08 Apr 2025 08:54:28 +0000
Message-ID: <397040.c2785719132@nixpkgs.nixlore.dev>
In-Reply-To: <397040@nixpkgs.nixlore.dev>
References: <397040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397040#issuecomment-2785719132
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I should explain a bit my reasoning for merging, even though I initially disagreed:

cosmic-comp doesn't even require wrapping with `xwayland`. It requires xwayland to be present in the user environment (that bit is controlled by `programs.xwayland.enable`). So this respects user choice of disabling/enabling the option.

On other distributions too, `xwayland` is usually present in user environment.
