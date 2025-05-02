From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 02 May 2025 19:28:43 +0000
Message-ID: <395534.r2812759019@nixpkgs.nixlore.dev>
In-Reply-To: <395534@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#pullrequestreview-2812759019
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm iffy about adding something we know to be outdated and vulnerable to the tree. I'd welcome other reviewers to weigh in on the possible solutions for this.

For now, I'd recommend waiting for the rewrite before adding this to Nixpkgs. This package can be maintained in a separate, third-party flake for those who absolutely need it *right now*.
