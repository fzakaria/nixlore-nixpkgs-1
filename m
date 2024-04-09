From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Tue, 09 Apr 2024 09:58:58 +0000
Message-ID: <276695.c2044617258@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-2044617258
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/276695/commits/aacf05daec3141ce2bb34fd7c021a86401ac8c51 cleaned up python path and removed setuptools from the runtime dependencies, which seems to be required now by the `self-check` command which runs in `installCheckPhase`. There was a version bump on master since the last CI run on this PR, that's why it wasn't catched. I'll open a PR, thanks for the ping @pogopaule.
