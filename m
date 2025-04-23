From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] godot_4{_3,_4}{,-mono}: add source build of export template
Date: Wed, 23 Apr 2025 15:49:12 +0000
Message-ID: <400897.c2824759350@nixpkgs.nixlore.dev>
In-Reply-To: <400897@nixpkgs.nixlore.dev>
References: <400897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400897#issuecomment-2824759350
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also disables 'sowrap' and instead links dependencies directly.  This avoids needing `autoPatchelfHook`.
