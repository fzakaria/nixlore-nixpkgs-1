From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyscf: migrate tests from nose to pytest
Date: Thu, 26 Oct 2023 15:23:00 +0000
Message-ID: <263588.c1781345542@nixpkgs.nixlore.dev>
In-Reply-To: <263588@nixpkgs.nixlore.dev>
References: <263588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263588#issuecomment-1781345542
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one failing test case on darwin is very wrong, not just a little. I see no good reason for this, as 2200 other test cases apparently pass ... :) I can just disable this one, too, but this seems fishy. However, the alternative is to disable darwin completely, also meh ...
