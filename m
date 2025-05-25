From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 0.2.122 -> 1.0.1
Date: Sun, 25 May 2025 03:04:12 +0000
Message-ID: <410548.c2907576428@nixpkgs.nixlore.dev>
In-Reply-To: <410548@nixpkgs.nixlore.dev>
References: <410548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410548#issuecomment-2907576428
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're not supposed to merge directly into unstable. I think you should be merging against master and the nixpkgs machinery will merge master into unstable at somepoint.

Assuming what I am saying is correct (is there something that I don't see), this is a regression.
See: https://github.com/NixOS/nixpkgs/pull/410076

To follow it's progression, checkout:
https://nixpk.gs/pr-tracker.html?pr=410076
