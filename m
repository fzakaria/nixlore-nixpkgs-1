From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: add zlib to checkInputs on Darwin
Date: Mon, 20 Nov 2023 19:28:38 +0000
Message-ID: <268563.c1819671813@nixpkgs.nixlore.dev>
In-Reply-To: <268563@nixpkgs.nixlore.dev>
References: <268563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268563#issuecomment-1819671813
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why ofborg is failing .
Also if the checkPhase fails, the lib is probably required for buildInputs as well no ?
