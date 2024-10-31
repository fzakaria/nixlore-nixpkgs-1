From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: add rtmp nginx module
Date: Thu, 31 Oct 2024 21:30:49 +0000
Message-ID: <341918.c2450848055@nixpkgs.nixlore.dev>
In-Reply-To: <341918@nixpkgs.nixlore.dev>
References: <341918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341918#issuecomment-2450848055
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add rtmp nginx module to nginx because we use rtmp blog in configuration.

Is this required for every user of frigate? I think you can still add the rtmp module to your particular nginx configuration.
