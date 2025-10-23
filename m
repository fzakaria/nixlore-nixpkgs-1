From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl list-locales has empty output
Date: Thu, 23 Oct 2025 10:49:46 +0000
Message-ID: <267101.c3436270402@nixpkgs.nixlore.dev>
In-Reply-To: <267101@nixpkgs.nixlore.dev>
References: <267101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267101#issuecomment-3436270402
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As another argument for fixing this, cosmic desktop relies on localectl to populate the available locales:
https://github.com/pop-os/cosmic-settings/blob/2a3d0691c74aa7ed2900c9ff6dea60df6124f53f/cosmic-settings/src/pages/time/region.rs#L799-L803
