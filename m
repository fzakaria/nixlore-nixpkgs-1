From: "AhuracMusic" <AhuracMusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse gets killed whenever something tries to use it
Date: Wed, 06 Nov 2024 23:41:45 +0000
Message-ID: <334140.c2461018713@nixpkgs.nixlore.dev>
In-Reply-To: <334140@nixpkgs.nixlore.dev>
References: <334140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334140#issuecomment-2461018713
X-GitHub-Login: AhuracMusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I misread your conf, in `/modules/workstation/gaming.nix` the line about `rtkit` isn't unconditionally applied ?
If you found another workaround, I'm curious. Otherwise, you have this trick in the meantime.
