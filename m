From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyseerr: 2.1.0 -> 2.2.3
Date: Mon, 06 Jan 2025 08:24:30 +0000
Message-ID: <371028.c2572544787@nixpkgs.nixlore.dev>
In-Reply-To: <371028@nixpkgs.nixlore.dev>
References: <371028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371028#issuecomment-2572544787
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also remove with lib in meta

Hey mate, thanks for your feedback. However, I checked a few packages, like Jellyfin and pg_dump, and noticed that most use the `rec` or `rev` attribute along with the `with lib` approach. I'm not sure if it makes sense to diverge? Especially since my changes are not about the general package but rather a simple update.
