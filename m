From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabios: disable PIE hardening
Date: Fri, 03 Jan 2025 18:12:24 +0000
Message-ID: <370618.c2569630451@nixpkgs.nixlore.dev>
In-Reply-To: <370618@nixpkgs.nixlore.dev>
References: <370618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370618#issuecomment-2569630451
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we disabling `pie`?

Well, the build failed after `ld: warning: creating DT_TEXTREL in a PIE`. Since a lot of other hardenings are already disabled I assume the situation is similar to #370581.
