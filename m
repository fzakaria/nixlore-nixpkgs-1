From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-cloudflare-exporter: 0.0.16 -> 0.3.0
Date: Fri, 15 Nov 2024 08:33:21 +0000
Message-ID: <336944.c2478229200@nixpkgs.nixlore.dev>
In-Reply-To: <336944@nixpkgs.nixlore.dev>
References: <336944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336944#issuecomment-2478229200
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.updateScript = nix-update-script { };` does seem to handle `vendorHash`, though it grabs those `cloudflare-exporter-x.y.z` tags you mentioned. probably could be made to work properly if called with the right parameters though, if you want to try that?
