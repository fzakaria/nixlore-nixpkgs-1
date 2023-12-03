From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Sun, 03 Dec 2023 13:41:20 +0000
Message-ID: <271288.c1837484270@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1837484270
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ i can throw in a Boolean toggle for this option. I'm guessing based on your comment that you would lean toward defaulting that off so that we don't break any existing packages rather than on so that any broken packages need to be updated to override the toggle, but want to confirm that with you.
