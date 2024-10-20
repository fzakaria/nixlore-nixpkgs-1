From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klassy: init at 6.4.breeze6.4.0
Date: Sun, 20 Oct 2024 13:43:24 +0000
Message-ID: <318772.r2380463096@nixpkgs.nixlore.dev>
In-Reply-To: <318772@nixpkgs.nixlore.dev>
References: <318772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318772#pullrequestreview-2380463096
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

You only need to check that `mainProgram` is set to `null` for the Qt5 case. Otherwise the evaluation fails (see Ofborg CI)

Reviewed-by: stv0g <stv0g@users.noreply.github.com>
