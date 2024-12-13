From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Fri, 13 Dec 2024 17:03:39 +0000
Message-ID: <359145.c2541875651@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2541875651
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vendored all the dependencies and looked for non-normalised UTF-8 file names and that does not seem to be the problem. I also didn't find any pair of files whose names are equal up to case.
