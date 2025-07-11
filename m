From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.05] [staging] git: 2.50.0 -> 2.50.1
Date: Fri, 11 Jul 2025 10:18:37 +0000
Message-ID: <423647.c3061670151@nixpkgs.nixlore.dev>
In-Reply-To: <423647@nixpkgs.nixlore.dev>
References: <423647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423647#issuecomment-3061670151
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Rather than bumping 25.05 to Git v2.50.1, would we be better backing this change out and instead bumping to v2.49.1, which provides these security fixes but has fewer other changes?

I don't have any particular preferences here, and I don't think there's anything particularly scary in the Git 2.49 -> 2.50 update, but I'd default to keeping the stable Nixpkgs branches on the base Git version they originally shipped with.
