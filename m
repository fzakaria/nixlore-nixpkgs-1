From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: 3.5.0->3.5.1
Date: Wed, 27 Mar 2024 17:09:57 +0000
Message-ID: <297234.c2023336524@nixpkgs.nixlore.dev>
In-Reply-To: <297234@nixpkgs.nixlore.dev>
References: <297234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297234#issuecomment-2023336524
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in the comment, upstream's 18-month support window isn't a hard and fast rule, considering they sometimes release new versions the day before support supposedly ends. Removing what is essentially a 3 month old release as EOL doesn't make sense.

As for upstream being bothered by bug reports for unsupported versions, two of the three highest priority issues on upstream's jira are bug reports for spark 3.3.

That being said, you're right, 24.05 is not that far away. Adding it back just to remove it in a month is not worth the hassle. At least for future versions, please avoid removing packages that are deprecated by technicality.
