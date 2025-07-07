From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3d: fix build after assimp update
Date: Mon, 07 Jul 2025 17:36:26 +0000
Message-ID: <423267.c3046026016@nixpkgs.nixlore.dev>
In-Reply-To: <423267@nixpkgs.nixlore.dev>
References: <423267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423267#issuecomment-3046026016
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might it make sense to add `f3d` to assimp `passthru.tests` to make sure this doesn't happen again?

I've not done that in any of my packages, and I don't consider it a good way to track reverse dependencies. Maybe we can alter nixpkgs-review so it becomes better in such use cases.
