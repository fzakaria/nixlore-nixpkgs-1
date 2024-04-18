From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: package is not using option extraUpFlags
Date: Thu, 18 Apr 2024 17:10:42 +0000
Message-ID: <276912.c2064603509@nixpkgs.nixlore.dev>
In-Reply-To: <276912@nixpkgs.nixlore.dev>
References: <276912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276912#issuecomment-2064603509
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caught me out too - could just be as simple as a warning/error when setting `extraUpFlags` without `authKeyFile`?
