From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Sun, 26 Jan 2025 10:14:52 +0000
Message-ID: <373461.c2614311167@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#issuecomment-2614311167
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tested with `buildWebViewerFeatures`being `[ ]`, `null` and `["grpc" "map_view"]` to check everything is working fine.  Opt out of `analytics` (and linked the readme in case someone wants more information without digging by himself.
Tell me if this is what you had in mind
