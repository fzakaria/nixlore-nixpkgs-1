From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: remove unused udev input
Date: Wed, 08 May 2024 09:40:44 +0000
Message-ID: <310041.r2045172583@nixpkgs.nixlore.dev>
In-Reply-To: <310041@nixpkgs.nixlore.dev>
References: <310041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310041#pullrequestreview-2045172583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.

Mildly related, I wonder if we perhaps should declare the path in `udev.passthru.udevdir` so that we do not have to duplicate it everywhere. We already do that with `glib`. But that’s for wider discussion.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
