From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: update to qt6
Date: Fri, 20 Jun 2025 10:00:35 +0000
Message-ID: <399668.c2990639667@nixpkgs.nixlore.dev>
In-Reply-To: <399668@nixpkgs.nixlore.dev>
References: <399668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399668#issuecomment-2990639667
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The QML in the `calamares-nixos-extensions` repo needs porting to Qt 6. There’s examples of a Qt 5 and Qt 6 extension page thingy in the Calamares repository that you could use for reference. I was working on this to reduce ISO closure size but I got bored. You might want to take a look at https://github.com/emilazy/nixpkgs/commits/push-zkkxlquwrylt, which contains additional changes compared to this PR; feel free to reuse my commits.
