From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Tue, 24 Jun 2025 12:11:53 +0000
Message-ID: <419493.c3000101650@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3000101650
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except in the case where D-Bus hasn't started yet, right? If we try systemd first, that problem can't happen on systems using systemd.
