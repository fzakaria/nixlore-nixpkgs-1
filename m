From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleBluez: init at 0.7.3, simpleDBus: init at 0.7.3, zmkBATx: init at 1.0.1
Date: Thu, 30 May 2024 14:45:47 +0000
Message-ID: <315844.c2139768091@nixpkgs.nixlore.dev>
In-Reply-To: <315844@nixpkgs.nixlore.dev>
References: <315844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315844#issuecomment-2139768091
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like how `simpleDBus` and `simpleBluez` are basically the same but I can't think of a smart way to manage this problem with the new `by-name` layout.
Perhaps I could define `simpleDBus` as `simpleBluez.override { ... }` changing the subdirectory used as source but why not the opposite then? There isn't a privileged one...
