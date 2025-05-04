From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] espanso: adding packages from espanso/hub as plugins
Date: Sun, 04 May 2025 04:06:58 +0000
Message-ID: <403156.c2848991683@nixpkgs.nixlore.dev>
In-Reply-To: <403156@nixpkgs.nixlore.dev>
References: <403156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403156#issuecomment-2848991683
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, awesome effort here!

Please review the PR naming conventions; I *think* you'll be expected to squash this into two commits: one for adding yourself to the list of maintainers, and a second that will be something along the lines of `espansoPlugins: init at ...` (though I'm not sure what to put for the version number, since there are a bunch of them, and I doubt that `init`-ing each separately would be advisable). Someone more senior may need to chime in.
