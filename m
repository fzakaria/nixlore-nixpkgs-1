From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains-plugin (github-copilot)
Date: Sun, 20 Apr 2025 17:20:06 +0000
Message-ID: <400317.c2817262533@nixpkgs.nixlore.dev>
In-Reply-To: <400317@nixpkgs.nixlore.dev>
References: <400317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400317#issuecomment-2817262533
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using the unstable release (2025.1 IDEs)? If not, I don't think the referenced commit (bumping versions to 2025.1) is related. 
However there were some other recent changes that could be related:
https://github.com/NixOS/nixpkgs/pull/366290
https://github.com/NixOS/nixpkgs/issues/366062
