From: "revam" <revam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {shoko-webui,shoko,nixos/shoko}: init
Date: Sun, 27 Apr 2025 08:28:19 +0000
Message-ID: <350065.c2833322381@nixpkgs.nixlore.dev>
In-Reply-To: <350065@nixpkgs.nixlore.dev>
References: <350065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350065#issuecomment-2833322381
X-GitHub-Login: revam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. that cache is not updated frequently
2. it's not supposed to be programmatically fetched on a timer (we can't stop you if you do, but please don't)
