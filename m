From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Tue, 17 Dec 2024 07:23:53 +0000
Message-ID: <364135.c2547682087@nixpkgs.nixlore.dev>
In-Reply-To: <364135@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#issuecomment-2547682087
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another observation, `services.pinchflat.mediaDir` and `services.pinchflat.dataDir` depend on each other. If one changes dataDir without changing mediaDir, downloads break as default `mediaDir` is a subdirectory of `dataDir`. This is only apparent if one is checking systemd logs, as everything appears to be running fine in GUI other than the lack of growth in downloads/library size. Maybe just set it to $dataDir/media by default?.

Absolutely, good call. Should have done that from the get-go.
