From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: fix: missing mkdir
Date: Mon, 07 Jul 2025 17:32:27 +0000
Message-ID: <423268.c3046016755@nixpkgs.nixlore.dev>
In-Reply-To: <423268@nixpkgs.nixlore.dev>
References: <423268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423268#issuecomment-3046016755
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized that this should already happen through StateDirectory, it just... isn't, somehow

Edit: well I'm an idiot. Disregard.
