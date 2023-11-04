From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Sat, 04 Nov 2023 01:43:12 +0000
Message-ID: <265056.r1713682622@nixpkgs.nixlore.dev>
In-Reply-To: <265056@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#pullrequestreview-1713682622
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If this was adding a single service user or something, a module would make sense; however as is, any potential module would simply be duplicating `users.users.<names>.extraGroups`.

If you want, you can add a note in the `meta.longDescription` of the package mentioning which groups are needed, but I think a module is inappropriate.
