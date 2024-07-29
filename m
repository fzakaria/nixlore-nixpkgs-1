From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flashrom: 1.3.0 -> 1.4.0
Date: Mon, 29 Jul 2024 16:40:39 +0000
Message-ID: <330581.c2256407761@nixpkgs.nixlore.dev>
In-Reply-To: <330581@nixpkgs.nixlore.dev>
References: <330581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330581#issuecomment-2256407761
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly amending that patch to give an informative error message referencing the upstream bug, rather than defaulting to the standard "Please report this to flashrom@flashrom.org" message, so that we don't cause unnecessary trouble and confusion for upstream.
