From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5779 -> 1.7.5919
Date: Tue, 02 Jul 2024 18:03:19 +0000
Message-ID: <322142.c2203984686@nixpkgs.nixlore.dev>
In-Reply-To: <322142@nixpkgs.nixlore.dev>
References: <322142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322142#issuecomment-2203984686
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI (since you mentioned it on a deleted comment), the reason I was not updating to the latest version was because of the SDL 2.30.4 requirement, which isn't on nixpkgs yet.
Though there's nothing to prevent patching around it, since only CMake is actually "requiring" it.
