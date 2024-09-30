From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web view and add pulseaudio dependency
Date: Mon, 30 Sep 2024 22:35:21 +0000
Message-ID: <344377.c2384296714@nixpkgs.nixlore.dev>
In-Reply-To: <344377@nixpkgs.nixlore.dev>
References: <344377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344377#issuecomment-2384296714
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming that this fix also addresses the issues reported in #344931
In my case however I have pipewire enabled at system level (with pulseaudio compatibility) so I didn't need to include the pulseaudio specific settings.
