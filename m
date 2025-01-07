From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Tue, 07 Jan 2025 17:12:24 +0000
Message-ID: <368138.c2575826432@nixpkgs.nixlore.dev>
In-Reply-To: <368138@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#issuecomment-2575826432
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I think this derivation would make more sense if it was 2 separate files instead

Why? The difference is just the folder path. Upstream tries to keep them similar

The difference between them is just the tauri version (v1 vs v2)
