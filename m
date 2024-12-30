From: "Bwc9876" <Bwc9876@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owmods-gui: init at 0.15.0
Date: Mon, 30 Dec 2024 21:33:47 +0000
Message-ID: <369213.c2565938050@nixpkgs.nixlore.dev>
In-Reply-To: <369213@nixpkgs.nixlore.dev>
References: <369213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369213#issuecomment-2565938050
X-GitHub-Login: Bwc9876
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yep! Seems we were adding the args in `postFixup` after the wrapper already ran, moved it to `preFixup` and it seems to work now.
