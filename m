From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.sniprun: 1.3.16 -> 1.3.17
Date: Mon, 10 Feb 2025 21:38:44 +0000
Message-ID: <380992.c2649299707@nixpkgs.nixlore.dev>
In-Reply-To: <380992@nixpkgs.nixlore.dev>
References: <380992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380992#issuecomment-2649299707
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM overall, would have preferred 2 commits at least for the version bump and the derivation cleanup / tweaks.

I needed to update the patch for the update and switched to `substituteAll` in the meantime. That's why it was not too practical to split it.
