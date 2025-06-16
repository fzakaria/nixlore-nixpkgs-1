From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ardour: 8.11 -> 8.12, use finalAttrs pattern
Date: Mon, 16 Jun 2025 19:07:34 +0000
Message-ID: <416831.c2977770257@nixpkgs.nixlore.dev>
In-Reply-To: <416831@nixpkgs.nixlore.dev>
References: <416831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416831#issuecomment-2977770257
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `use finalAttrs pattern` commit scrambles around the derivation attributes quite a lot. Is that intended? Because the diff isn't really readable to me like this, especially since the lists `buildInputs` and `nativeBuildInputs` are quite long for ardour...

The package needed to be formatted for CI. If you want, I can split up the diff.

See https://github.com/NixOS/nixpkgs/actions/runs/15666975421/job/44132400559
