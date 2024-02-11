From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsecret: 0.21.2 -> 0.21.3
Date: Sun, 11 Feb 2024 15:51:32 +0000
Message-ID: <288055.r1874392552@nixpkgs.nixlore.dev>
In-Reply-To: <288055@nixpkgs.nixlore.dev>
References: <288055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288055#pullrequestreview-1874392552
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure if we want to look at replacing gnome-keyring's PAM module with libsecret's, as this moves it there, or leave that for later.

Otherwise the changes look fine, cause that's not built by default.

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
