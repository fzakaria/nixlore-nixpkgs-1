From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-signal: fix build with goolm, enable checks & version test
Date: Tue, 05 Nov 2024 15:29:34 +0000
Message-ID: <353730.c2457479417@nixpkgs.nixlore.dev>
In-Reply-To: <353730@nixpkgs.nixlore.dev>
References: <353730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353730#issuecomment-2457479417
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this runs sufficiently well, we could consider switching the default to `withGoolm ? true` in the future.
As the current libolm default results in this package being marked as insecure, it already requires further user configuration to use.
