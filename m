From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uemacs: init at 4.0-unstable-2018-07-19
Date: Sun, 21 Jan 2024 00:20:33 +0000
Message-ID: <280151.c1902459383@nixpkgs.nixlore.dev>
In-Reply-To: <280151@nixpkgs.nixlore.dev>
References: <280151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280151#issuecomment-1902459383
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reasons for removal in #101112 no longer apply.

The buffer overflow is fixed (likely due to a newer version), someone sacrificed themself as `meta.maintainer` and the whole `licenses.unfree` has been somewhat discussed (and has a comment above mentioning non-commercial now).
