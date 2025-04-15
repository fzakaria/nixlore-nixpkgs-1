From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Tue, 15 Apr 2025 12:09:37 +0000
Message-ID: <372979.c2804832532@nixpkgs.nixlore.dev>
In-Reply-To: <372979@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#issuecomment-2804832532
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this may have broken more NixOS tests. I've found an instance of this in the GitLab test which blocks the channel https://github.com/NixOS/nixpkgs/pull/398846. It's likely worth checking if this affects other tests as well.
