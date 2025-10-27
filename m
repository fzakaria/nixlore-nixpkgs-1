From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: make aliases supported for 2 years/4 releases
Date: Mon, 27 Oct 2025 11:52:56 +0000
Message-ID: <414656.c3450893980@nixpkgs.nixlore.dev>
In-Reply-To: <414656@nixpkgs.nixlore.dev>
References: <414656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414656#issuecomment-3450893980
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're working on the by-name basics for #442066, which would encode *a* policy for this into those structured aliases. The idea is to progress them from warning to throw automatically and cause a CI failure when bumping the nixpkgs version number, so that they will be dropped.
