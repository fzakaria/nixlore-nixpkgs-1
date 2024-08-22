From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 2.1.2 -> 2.2.0
Date: Thu, 22 Aug 2024 15:53:48 +0000
Message-ID: <336564.c2305109082@nixpkgs.nixlore.dev>
In-Reply-To: <336564@nixpkgs.nixlore.dev>
References: <336564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336564#issuecomment-2305109082
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that PGO is in conflict with reproducibility, and this package is in the closure of several critical packages like `ffmpeg`, so this would most likely compromise the reproducibility of the installer ISOs.
