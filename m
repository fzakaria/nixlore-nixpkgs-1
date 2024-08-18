From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libwebp: build with cmake
Date: Sun, 18 Aug 2024 23:51:41 +0000
Message-ID: <335702.c2295440002@nixpkgs.nixlore.dev>
In-Reply-To: <335702@nixpkgs.nixlore.dev>
References: <335702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335702#issuecomment-2295440002
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to consider including `ninja` in `nativeBuildInputs` for a faster build.
