From: "caesay" <caesay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Sat, 07 Sep 2024 16:05:16 +0000
Message-ID: <340125.c2335713181@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2335713181
X-GitHub-Login: caesay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smoogipoo to answer your question, to disable velopack you should NOT call VelopackApp builder functions, which assume updates are handled by velopack. I assume you can check for the existance of your custom flag and then conditionally call it. Velopack also does not support updating extracted AppImage applications on Linux.
