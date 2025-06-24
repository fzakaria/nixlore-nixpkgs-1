From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Tue, 24 Jun 2025 12:16:09 +0000
Message-ID: <419493.c3000119458@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3000119458
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Except in the case where D-Bus hasn't started yet, right?

Yep!

> If we try systemd first, that problem can't happen on systems using systemd.

Do you mean to ask if `systemctl --user import-environment || dbus<long-cmd>` is more appropriate than my current proposal? Then yes. Otherwise, I don't follow.
