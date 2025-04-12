From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.home-assistant-chip-wheels cross: Could not run pkg-config
Date: Sat, 12 Apr 2025 14:13:16 +0000
Message-ID: <397769.c2798847308@nixpkgs.nixlore.dev>
In-Reply-To: <397769@nixpkgs.nixlore.dev>
References: <397769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397769#issuecomment-2798847308
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

piptools `pip-compile` does not support cross at all. This will not work without some significant dirty hacks

<https://github.com/jazzband/pip-tools?tab=readme-ov-file#cross-environment-usage-of-requirementsinrequirementstxt-and-pip-compile>

> As the resulting requirements.txt can differ for each environment, users must execute pip-compile on each Python environment separately to generate a requirements.txt valid for each said environment.
