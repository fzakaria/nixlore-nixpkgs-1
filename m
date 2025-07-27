From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.scipy: use external system libraries as dependencies
Date: Sun, 27 Jul 2025 12:30:33 +0000
Message-ID: <422321.c3124379200@nixpkgs.nixlore.dev>
In-Reply-To: <422321@nixpkgs.nixlore.dev>
References: <422321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422321#issuecomment-3124379200
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @symphorien for the approval! I too tested that a particular `scipy.special` function that uses a boost function internally (according to their docs) still works, but I was wondering why it doesn't gain a reference to `boost`... Do you have an idea?
