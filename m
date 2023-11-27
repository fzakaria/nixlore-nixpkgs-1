From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd package rewrite
Date: Mon, 27 Nov 2023 18:19:18 +0000
Message-ID: <269620.c1828378502@nixpkgs.nixlore.dev>
In-Reply-To: <269620@nixpkgs.nixlore.dev>
References: <269620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269620#issuecomment-1828378502
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also v255 changes many of the meson options to features so we would have needed to change much of this PR yet again. IMHO there is no reason to switch to the lib.meson* functions before v255, see https://github.com/NixOS/nixpkgs/pull/265951
