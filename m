From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-23.11] appflowy: 0.3.8. -> 0.5.4
Date: Sun, 14 Apr 2024 10:44:40 +0000
Message-ID: <303905.c2054004900@nixpkgs.nixlore.dev>
In-Reply-To: <303905@nixpkgs.nixlore.dev>
References: <303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303905#issuecomment-2054004900
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of problems with the contributing doc around this subject - it would be possible to argue almost any change meets the criteria. The problem is that upstream authors are very bad at knowing what is a "breaking change" and frankly even feature additions have the possibility of introducing new bugs. Ultimately it's probably up to you with this being a "leaf" package though.
