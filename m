From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prosody extraConfig prints readFile functions wrong
Date: Fri, 03 Nov 2023 18:20:20 +0000
Message-ID: <265251.c1792927185@nixpkgs.nixlore.dev>
In-Reply-To: <265251@nixpkgs.nixlore.dev>
References: <265251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265251#issuecomment-1792927185
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, `readFile`-ing a secret wil put it in the (world-readable) store, so this doesn't sound like the best approach
