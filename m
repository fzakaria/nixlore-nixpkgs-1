From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Wed, 31 Jul 2024 12:06:16 +0000
Message-ID: <328472.r2209974000@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#pullrequestreview-2209974000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This definitely must be split up. Please create one PR for the lib changes with good commits where only one function is added. When that is merged we can add the core functionality and maybe convert a service. Then we can do a PR per service so that the respective maintainers can properly review them.

Also please follow the contributing guide when creating commits.
