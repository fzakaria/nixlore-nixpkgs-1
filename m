From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: Backport #300343 to release 23.11
Date: Tue, 16 Apr 2024 04:43:45 +0000
Message-ID: <303733.r2002566576@nixpkgs.nixlore.dev>
In-Reply-To: <303733@nixpkgs.nixlore.dev>
References: <303733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303733#pullrequestreview-2002566576
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`"Pleroma.Upload"` and `base_url` might need a `defaultText`, but it's odd that it was not caught by tests, maybe the state version for testing was 24.05, so the null was fine?
