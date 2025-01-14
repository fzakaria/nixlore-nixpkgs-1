From: "XenGi" <XenGi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jackett
Date: Tue, 14 Jan 2025 08:43:21 +0000
Message-ID: <371837.c2589326793@nixpkgs.nixlore.dev>
In-Reply-To: <371837@nixpkgs.nixlore.dev>
References: <371837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371837#issuecomment-2589326793
X-GitHub-Login: XenGi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question is when this will hit 24.11? My current jackett installation is broken. I can't update my system.

I also remember that this was not the first time this test fails, this repeats yearly (https://github.com/NixOS/nixpkgs/issues/286500). Did they just +1 the year in their code but the fixed date is still in there? I don't get what this test is supposed to do anyway. A test that depends on something external like the current years seems broken..
