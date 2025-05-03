From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koodo-reader: 1.7.4 -> 2.0.9
Date: Sat, 03 May 2025 00:50:27 +0000
Message-ID: <395560.c2848327998@nixpkgs.nixlore.dev>
In-Reply-To: <395560@nixpkgs.nixlore.dev>
References: <395560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395560#issuecomment-2848327998
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing the xcbuild from nativeBuildInputs...

IIRC this is because yarnConfigHook doesn't set up the same node-gyp override as npmConfigHook (npmConfigHook patches the xcbuild dependency out).

I should probably look into whether or not we should also have this logic in the yarnConfigHook.
