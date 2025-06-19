From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Thu, 19 Jun 2025 20:33:06 +0000
Message-ID: <391520.c2989101717@nixpkgs.nixlore.dev>
In-Reply-To: <391520@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#issuecomment-2989101717
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lists in Nix allows for any element to have a different type, correct? My idea is to use an attribute value with key `untestable`, which is a boolean. It skips the test if it is true. I believe this approach would be exactly what @fricklerhandwerk is proposing.
