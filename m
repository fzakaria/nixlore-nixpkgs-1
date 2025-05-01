From: "mnaser" <mnaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Update OpenStack clients
Date: Thu, 01 May 2025 21:35:07 +0000
Message-ID: <403165.r2810782006@nixpkgs.nixlore.dev>
In-Reply-To: <403165@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165#pullrequestreview-2810782006
X-GitHub-Login: mnaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Issue seems to be here:

https://github.com/NixOS/nixpkgs/pull/403165/files#diff-b4316dbcbb3675b9d7dbd2478f28ce06db660275b856af7c241b6c989fde6989R29-R30

I think we should use `pythonRelaxDeps` instead :)
