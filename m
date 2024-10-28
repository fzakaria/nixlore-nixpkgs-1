From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-grab: init at 0.3.0
Date: Mon, 28 Oct 2024 23:57:02 +0000
Message-ID: <346658.r2400450504@nixpkgs.nixlore.dev>
In-Reply-To: <346658@nixpkgs.nixlore.dev>
References: <346658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346658#pullrequestreview-2400450504
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff is quite minimal and LGTM apart from this.

How significant is the self-updater? These need to be disabled in most cases as they're likely to misbehave with Nix.

@griffi-gh could you comment on whether the package works as expected?
