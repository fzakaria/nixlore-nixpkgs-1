From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: pass correct -B prefix
Date: Mon, 31 Mar 2025 20:25:08 +0000
Message-ID: <395000.c2767318478@nixpkgs.nixlore.dev>
In-Reply-To: <395000@nixpkgs.nixlore.dev>
References: <395000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395000#issuecomment-2767318478
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I noticed a little mistake, `targetPrefix` should come from bintools not cc itself. Fixing it...
