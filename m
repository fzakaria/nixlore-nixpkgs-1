From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csend: init at 0.1.1
Date: Fri, 16 May 2025 22:19:49 +0000
Message-ID: <407578.r2847705861@nixpkgs.nixlore.dev>
In-Reply-To: <407578@nixpkgs.nixlore.dev>
References: <407578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407578#pullrequestreview-2847705861
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Consider adding `runHook` for the `installPhase`. Uisng `finalAttrs` could be nice too!
