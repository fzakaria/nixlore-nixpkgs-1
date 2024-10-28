From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jack: Fix jack-session init script
Date: Mon, 28 Oct 2024 21:50:13 +0000
Message-ID: <329784.r2400310919@nixpkgs.nixlore.dev>
In-Reply-To: <329784@nixpkgs.nixlore.dev>
References: <329784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329784#pullrequestreview-2400310919
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

jack_wait would only be available if jack-example-tools is in the systemPackages, I think.

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
