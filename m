From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: make $out/bin/zed the CLI, not the main binary
Date: Thu, 04 Jul 2024 07:50:02 +0000
Message-ID: <324500.c2208334131@nixpkgs.nixlore.dev>
In-Reply-To: <324500@nixpkgs.nixlore.dev>
References: <324500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324500#issuecomment-2208334131
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this patch !

The darwin build is currently broken as we need for an upstream change (the switch to the pure rust implementation of livekit).
