From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.05] signal-desktop.webrtc: use gn_2233 to unbreak
Date: Sun, 22 Jun 2025 19:00:32 +0000
Message-ID: <419048.r2948271564@nixpkgs.nixlore.dev>
In-Reply-To: <419048@nixpkgs.nixlore.dev>
References: <419048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419048#pullrequestreview-2948271564
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please also extend your commit message to contain the motivation for those changes?

It does not have to be much, just something like "Init as new variant of gn because the current version is too old for signal-desktop's webrtc fork and we don't want to update gn on stable" and "to unbreak build because gn is too old".
