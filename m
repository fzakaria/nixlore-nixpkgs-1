From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4.1.1
Date: Wed, 23 Apr 2025 08:56:20 +0000
Message-ID: <400606.r2786493043@nixpkgs.nixlore.dev>
In-Reply-To: <400606@nixpkgs.nixlore.dev>
References: <400606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400606#pullrequestreview-2786493043
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What worries me in this PR is that it might not be picked up for automatic update by the bot because the `version` attribute is set to `4.1.1`, while the tags on the repository have a different pattern.

I don't really know what's best to do here, this is the reason why I'd like someone else to have a look.
