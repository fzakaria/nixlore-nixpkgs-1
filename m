From: "Chan-Siu-Man" <Chan-Siu-Man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-table-chinese: 1.8.3 -> 1.8.12
Date: Tue, 06 May 2025 03:35:30 +0000
Message-ID: <392427.c2853179901@nixpkgs.nixlore.dev>
In-Reply-To: <392427@nixpkgs.nixlore.dev>
References: <392427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392427#issuecomment-2853179901
X-GitHub-Login: Chan-Siu-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that even the `preConfigurePhase`, which links `${cmake}/share/Modules`, is not needed after removing `cmake-fedora`.

This further simplifies the PR.
