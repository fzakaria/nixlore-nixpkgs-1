From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ardour: 8.11 -> 8.12, use finalAttrs pattern
Date: Mon, 16 Jun 2025 13:05:03 +0000
Message-ID: <416831.c2976581527@nixpkgs.nixlore.dev>
In-Reply-To: <416831@nixpkgs.nixlore.dev>
References: <416831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416831#issuecomment-2976581527
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `use finalAttrs pattern` commit scrambles around the derivation attributes quite a lot. Is that intended? Because the diff isn't really readable to me like this, especially since the lists `buildInputs` and `nativeBuildInputs` are quite long for ardour...
