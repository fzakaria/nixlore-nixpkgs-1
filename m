From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] teamspeak_client: update pluginsdk
Date: Tue, 01 Oct 2024 21:03:45 +0000
Message-ID: <345777.r2341459860@nixpkgs.nixlore.dev>
In-Reply-To: <345777@nixpkgs.nixlore.dev>
References: <345777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345777#pullrequestreview-2341459860
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This "updates" the pluginsdk but that's only used for the icon. This is necessary because the previously used URL now 404s.

The other commits are insubstantial refactors that do not change eval result.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
