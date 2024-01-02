From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Tue, 02 Jan 2024 22:04:55 +0000
Message-ID: <269726.r1801150703@nixpkgs.nixlore.dev>
In-Reply-To: <269726@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#pullrequestreview-1801150703
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Flood also supports stateful configuration of its auth/client configuration, which I _might_ encourage using instead of creating options which leak secrets to the Nix store (though that is a very weak argument...).
