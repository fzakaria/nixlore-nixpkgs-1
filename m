From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: 0.8.1 -> 0.8.2
Date: Sun, 20 Apr 2025 12:32:29 +0000
Message-ID: <400087.r2780234099@nixpkgs.nixlore.dev>
In-Reply-To: <400087@nixpkgs.nixlore.dev>
References: <400087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400087#pullrequestreview-2780234099
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Keep in mind that `libsignal-ffi` also needs an update and it needs to match exactly what mautrix-signal is using. Otherwise we're subject to unexpected bugs.

I did it myself this time since I only noticed after deploying this to my own setup for testing :see_no_evil:

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
