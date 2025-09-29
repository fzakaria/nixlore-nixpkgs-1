From: "whitespire" <whitespire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-session: properly update all environment variables for session
Date: Mon, 29 Sep 2025 08:19:38 +0000
Message-ID: <419493.c3345625710@nixpkgs.nixlore.dev>
In-Reply-To: <419493@nixpkgs.nixlore.dev>
References: <419493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419493#issuecomment-3345625710
X-GitHub-Login: whitespire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what is the statusfor this PR? I myself am facing the issue where the keyrings (kwallet, gnome-keyring) are unavailable and require running dbus-update-activation-environment to fix it.
