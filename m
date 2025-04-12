From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabridge: misbehaving plugins
Date: Sat, 12 Apr 2025 18:31:38 +0000
Message-ID: <375460.c2798940838@nixpkgs.nixlore.dev>
In-Reply-To: <375460@nixpkgs.nixlore.dev>
References: <375460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375460#issuecomment-2798940838
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated my system but get `Could not find 'libyabridge-vst3.so'` with bitwig, even with the overlay. `yabridgectl status` says everything looks good though. Similar issues seem to be opened on yabridge's repo and at this point I don't really know how to troubleshoot this further. Bitwig + yabridge on ubuntu with distrobox works fine though.

The newest update seems to fix the GUI offset issue so these fixes should no longer be needed.
