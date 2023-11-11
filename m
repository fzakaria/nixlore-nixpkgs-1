From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.urllib3: 2.0.6 -> 2.0.7
Date: Sat, 11 Nov 2023 16:13:10 +0000
Message-ID: <264917.c1806854975@nixpkgs.nixlore.dev>
In-Reply-To: <264917@nixpkgs.nixlore.dev>
References: <264917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264917#issuecomment-1806854975
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm tests fail for me on nixos x86_64:

Yeah, I just made them reachable via `passthru.tests`. I'm not sure what is going on there, but since we weren't running them for years...
