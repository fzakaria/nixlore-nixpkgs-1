From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Tue, 10 Sep 2024 02:16:44 +0000
Message-ID: <324637.c2339475912@nixpkgs.nixlore.dev>
In-Reply-To: <324637@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#issuecomment-2339475912
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this appears to build and is largely functional, any attempt to use functions involving the file picker fail with `[ERROR] pick_file error No such file or directory (os error 2)`.
