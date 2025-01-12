From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ejabberd: fix mod_matrix_gw
Date: Sun, 12 Jan 2025 19:09:12 +0000
Message-ID: <373257.r2545501108@nixpkgs.nixlore.dev>
In-Reply-To: <373257@nixpkgs.nixlore.dev>
References: <373257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373257#pullrequestreview-2545501108
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`curl "https://@HOST@:8448/_matrix/key/v2/server"` should fail if this bug is real.

https://federationtester.matrix.org querying this URL to verify federation is properly set up & is what caused the Ejabberd server to report a runtime error, not startup.
