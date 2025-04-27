From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtdeclarative: fix code-signing on Darwin
Date: Sun, 27 Apr 2025 01:18:02 +0000
Message-ID: <398849.c2832854112@nixpkgs.nixlore.dev>
In-Reply-To: <398849@nixpkgs.nixlore.dev>
References: <398849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398849#issuecomment-2832854112
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra for 24.11 is failing because it can’t find `codesign`. It also needs https://github.com/NixOS/nixpkgs/commit/5ee44006365d2b2f184eef6dd6a2ec64561d8a4a.
