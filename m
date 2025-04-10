From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: 0.11.6-unstable-2025-02-04 -> 0.11.7
Date: Thu, 10 Apr 2025 10:03:51 +0000
Message-ID: <396912.c2792226227@nixpkgs.nixlore.dev>
In-Reply-To: <396912@nixpkgs.nixlore.dev>
References: <396912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396912#issuecomment-2792226227
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@provokateurin The automatic backport failed for 0.11.x. I asked a few weeks ago (https://github.com/NixOS/nixpkgs/pull/377252#issuecomment-2762194826) if it should be done but got no replies :/
I'd like the backport and don't mind doing it manually, if that's something that we want.
There are, however, breaking changes regarding configuration: https://github.com/stalwartlabs/mail-server/blob/v0.11.0/UPGRADING.md#upgrading-from-v010x-to-v0110 (some of these options are handled by the NixOS module tho)
