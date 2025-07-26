From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Sat, 26 Jul 2025 11:34:19 +0000
Message-ID: <397611.c3121658223@nixpkgs.nixlore.dev>
In-Reply-To: <397611@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#issuecomment-3121658223
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any of these options are fine IMO. I would personally bump to `0.54.0-unstable-2025-07-XX` (where `XX >= 09`) and this is what I recommended to downstream users in the past when someone else encountered the same problem. I do not know what the nixpkgs policy is.

Ok! I just realized that 0.55.0 was released. Is it also having the same issue? If so, then I'll update `yosys` to `0.55.0-unstable-2025-07-25`.
