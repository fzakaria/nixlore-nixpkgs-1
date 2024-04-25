From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages: update on 2024-04-12
Date: Thu, 25 Apr 2024 08:08:27 +0000
Message-ID: <294057.c2076613660@nixpkgs.nixlore.dev>
In-Reply-To: <294057@nixpkgs.nixlore.dev>
References: <294057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294057#issuecomment-2076613660
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  The broken .dkjson.src hash still stands.  Looks like a bad rebase of [063fa3f](https://github.com/NixOS/nixpkgs/commit/063fa3f37d1076d4151dd1a0b3e59f457c81512d), as there you changed hash but not version/URL, and the author date is a month older than commit date.

Ok, I have definitely not noticed. Do you want me to address it on this branch ?
