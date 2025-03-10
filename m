From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 133.0.6943.141 -> 134.0.6998.35
Date: Mon, 10 Mar 2025 15:33:34 +0000
Message-ID: <388602.c2711000656@nixpkgs.nixlore.dev>
In-Reply-To: <388602@nixpkgs.nixlore.dev>
References: <388602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388602#issuecomment-2711000656
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, just in case you aren't aware: https://github.com/ryantm/nixpkgs-update (`@r-ryantm`) has been failing to auto-update `google-chrome` for months now. #332229 broke it.
 
See https://nixpkgs-update-logs.nix-community.org/google-chrome/ and https://nixpkgs-update-logs.nix-community.org/google-chrome/2024-08-10.log (or any other log between 2024-08-10 and today).

You might want to fix that. Should be an easy enough fix.
