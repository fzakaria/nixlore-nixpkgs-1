From: "andresgongora" <andresgongora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bambu-studio: fix build deps
Date: Fri, 08 Nov 2024 17:14:39 +0000
Message-ID: <354265.c2465312350@nixpkgs.nixlore.dev>
In-Reply-To: <354265@nixpkgs.nixlore.dev>
References: <354265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354265#issuecomment-2465312350
X-GitHub-Login: andresgongora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu this is odd, vs code was blaming the last changes on you. My bad, I guess. But yes, the package is broken. I was doing my normal flake upgrade when I noticed. Cmake complains about the version of boost, the project requires at least v1.80 but it was set to v1.79.
