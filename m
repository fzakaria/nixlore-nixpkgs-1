From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Input-leap wayland support
Date: Thu, 12 Sep 2024 20:37:43 +0000
Message-ID: <341425.r2301369645@nixpkgs.nixlore.dev>
In-Reply-To: <341425@nixpkgs.nixlore.dev>
References: <341425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341425#pullrequestreview-2301369645
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you set `passthru.updateScript` to `unstableGitUpdater` in a seperate commit as well? This would make sure it is frequently bumped by the r-ryantm bot.
