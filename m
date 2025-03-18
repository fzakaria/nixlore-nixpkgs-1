From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-idle: init at 0-unstable-2024-03-11
Date: Tue, 18 Mar 2025 09:01:31 +0000
Message-ID: <390851.c2732193223@nixpkgs.nixlore.dev>
In-Reply-To: <390851@nixpkgs.nixlore.dev>
References: <390851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390851#issuecomment-2732193223
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests timeout sometimes, sometimes they aren’t relevant but tried, sometimes there are errors higher in the toolchain & the test won’t fail due to something in your changeset. If it’s not **red**, don’t worry about it too much. Maybe one day nixpkgs will get it fixed.
