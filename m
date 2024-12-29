From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/no-channel-pr: re run when base branch is updated
Date: Sun, 29 Dec 2024 17:04:38 +0000
Message-ID: <369179.c2564783450@nixpkgs.nixlore.dev>
In-Reply-To: <369179@nixpkgs.nixlore.dev>
References: <369179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369179#issuecomment-2564783450
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, Github will:

1. trigger the "edited" event
2. notice the workflow no longer applies
3. remove the previous failing workflow from the overview

In that case it should work. I am not familiar enough with GHA to say whether these steps are accurate however.
