From: "Ninja3047" <Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: unstable-2023-10-01 -> 1.32.2
Date: Sat, 17 Feb 2024 02:11:21 +0000
Message-ID: <286163.c1949604849@nixpkgs.nixlore.dev>
In-Reply-To: <286163@nixpkgs.nixlore.dev>
References: <286163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286163#issuecomment-1949604849
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I root caused this a bit ago
There was an issue in the pattern lang repo where it links a different version of the json library which causes the undefined symbol error.

I think this https://github.com/WerWolv/PatternLanguage/commit/1adcdd358d3772681242267ddd3459c9d0913796 need to be applied
