From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CoreFoundation: apply hook to correct platform
Date: Thu, 23 May 2024 18:21:41 +0000
Message-ID: <313773.c2127781498@nixpkgs.nixlore.dev>
In-Reply-To: <313773@nixpkgs.nixlore.dev>
References: <313773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313773#issuecomment-2127781498
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @toonn, thanks for the detailed review. Happy to answer your questions, but just in case you missed my comment, this was already reviewed in #284706. I'm just porting it over from `23.11` to `24.05` because the CF hook removal that was planned for `24.05` didn't make it in (#284629), so this is kind of fixing a regression.
