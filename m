From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.9.0 -> 2.9.1
Date: Thu, 22 May 2025 05:27:55 +0000
Message-ID: <390476.c2899951608@nixpkgs.nixlore.dev>
In-Reply-To: <390476@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476#issuecomment-2899951608
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CertainLach are you still interested in following through with this PR?
At this point I'd say we would want to:
- resolve conflicts (obviously)
- change the update scope to `2.9.0 => 2.9.2` as this release is more then a month out now
- imo backporting this to nixpkgs `25.05` makes also sense to not leave the stable branch with an outdated version of prusa-slicer
