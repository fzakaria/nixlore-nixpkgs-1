From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 3.7.3 -> 3.7.4
Date: Wed, 22 Nov 2023 06:36:02 +0000
Message-ID: <268622.c1822193126@nixpkgs.nixlore.dev>
In-Reply-To: <268622@nixpkgs.nixlore.dev>
References: <268622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268622#issuecomment-1822193126
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo this broke build on aarch64 because of https://github.com/rspamd/rspamd/issues/4701
