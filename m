From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Wed, 28 Aug 2024 03:50:35 +0000
Message-ID: <337261.c2314154011@nixpkgs.nixlore.dev>
In-Reply-To: <337261@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#issuecomment-2314154011
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a quick look at Tidal HiFi and we'll have to build from source instead of the prebuilt x86_64 binary. However, I did find this issue when looking into their issues. https://github.com/castlabs/electron-releases/issues/23#issuecomment-1878166709

> 2. The CDM contains video decoders, and thus requires MPEG-LA licensing. As long as the CDM is hosted by Google and dynamically installed from their servers, the license they have is enough. Hosting and/or bundling the CDM outside of Google could incur license requirements, and thus have legal consequences.

I am not 100% certain if this could cause us any legal issues. Just bringing this up so more knowledable individuals could say whether this is a problem or not.
