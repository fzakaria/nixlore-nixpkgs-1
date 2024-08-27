From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.05] cups: fix socket-only usage after CVE-2024-35235
Date: Tue, 27 Aug 2024 21:35:22 +0000
Message-ID: <337748.c2313621353@nixpkgs.nixlore.dev>
In-Reply-To: <337748@nixpkgs.nixlore.dev>
References: <337748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337748#issuecomment-2313621353
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh for some reason I failed to find the commit on the 2.4.x branch.

~Sounds like this would have been caught if the `cups-pdf` test were in cups' `passthru.tests`. Suggest adding it here (and of course on master)~ oh, fully read comment - but it's still probably worth adding it to `passthru.tests`
