From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelorama: Unpin godot version
Date: Sun, 25 May 2025 17:12:07 +0000
Message-ID: <410497.c2907951565@nixpkgs.nixlore.dev>
In-Reply-To: <410497@nixpkgs.nixlore.dev>
References: <410497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410497#issuecomment-2907951565
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we should leave this unpinned, because Godot does breaking changes in minor versions.  It was pinned originally because it broke in 4.4.  It can wait until 4.5.
