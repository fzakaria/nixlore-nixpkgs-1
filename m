From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Mon, 29 Jul 2024 10:22:33 +0000
Message-ID: <318226.c2255554679@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2255554679
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - it is only equivalent to looping over "${pkgsHostHost[@]}" "${pkgsHostTarget[@]}" when cmake is part of nativeBuildInputs

Yes precisely my point and I've no idea if that's intentional. The only use-cases I know use cmake setup hook exclusively in nativeBuildInputs so if I were writing this I'd go for the less generic logic
