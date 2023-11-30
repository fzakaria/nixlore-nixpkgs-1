From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] auditwheel: move to python3Packages, 5.1.2 -> 5.4.0
Date: Thu, 30 Nov 2023 23:34:26 +0000
Message-ID: <271225.r1758675636@nixpkgs.nixlore.dev>
In-Reply-To: <271225@nixpkgs.nixlore.dev>
References: <271225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271225#pullrequestreview-1758675636
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does this contain a change to `jupyterhub`? Surely that belongs in a separate PR.

The change to `playwright` sort of looks like a separate fix too.
