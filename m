From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Tue, 18 Mar 2025 20:00:52 +0000
Message-ID: <379891.c2734563688@nixpkgs.nixlore.dev>
In-Reply-To: <379891@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#issuecomment-2734563688
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `julec` is a self-hosting compiler, doesn't this want to now re-compile the `julec` code using the newly built `julec`, then have _that_ be the output of the derivation?
