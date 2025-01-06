From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NDI6 SDK + DistroAV obs-studio plugin
Date: Mon, 06 Jan 2025 13:35:47 +0000
Message-ID: <368924.c2573125758@nixpkgs.nixlore.dev>
In-Reply-To: <368924@nixpkgs.nixlore.dev>
References: <368924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368924#issuecomment-2573125758
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removed the passthru.tests directive for now as after reading the docs I didn't think it was something absolutely necessary and caused the pipelines check to hang

Don't worry about CI. OfBorg is dead, and it won't be running any tests anytime soon. Please re-add the tests if they weren't broken.
