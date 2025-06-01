From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: init at 1.9.6
Date: Sun, 01 Jun 2025 18:05:00 +0000
Message-ID: <402220.c2927635669@nixpkgs.nixlore.dev>
In-Reply-To: <402220@nixpkgs.nixlore.dev>
References: <402220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402220#issuecomment-2927635669
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IceDBorn It should be ok to treat `xdg-user-dirs` as an optional dependency. It looks like an error with `gettext` not being called first. I'll let @Faugus know.
