From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: 2023.3_5064 -> 2024.1_5118
Date: Tue, 23 Apr 2024 21:01:12 +0000
Message-ID: <306372.r2018288562@nixpkgs.nixlore.dev>
In-Reply-To: <306372@nixpkgs.nixlore.dev>
References: <306372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306372#pullrequestreview-2018288562
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Brilliant, @philiptaron, thanks for the update. (Pity they made the version numbering inconsistent for URL construction.) Just a couple of things:

1. Could you please split the version update and the AA change into two commits (this is feedback I got when I first uploaded this package)
2. Consider sticking the antialias-related system properties with the rest of the JRE command line construction

Thanks again.
