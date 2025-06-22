From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_ham: init
Date: Sun, 22 Jun 2025 11:47:09 +0000
Message-ID: <389291.c2994144832@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291#issuecomment-2994144832
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would really prefer an assumption of good intention here.

I'm sorry if this didn't come across in my previous message sufficiently clear, but I don't assume that any of that was malicious, but focused on how to clean this up now (i.e. I'm fine with a removal of the attribute-set on all active branches).

> This PR was done around a table of 4-5 Nixpkgs contributors and maintainers, and nobody mentioned anything

The thing is, we're kinda mainstream now with probably a few thousand contributors and several hundred committers and we all have different levels of knowledge abotu other subsystems. I won't go further into the onboarding-issue nixpkgs IMHO has, but I think this confirms that it's crucial to at least CC the maintainers of touched subsystems.
