From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema: init at 5.3.1
Date: Fri, 26 Apr 2024 01:27:11 +0000
Message-ID: <306835.r2023904437@nixpkgs.nixlore.dev>
In-Reply-To: <306835@nixpkgs.nixlore.dev>
References: <306835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306835#pullrequestreview-2023904437
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good, just recommend using `sourceRoot` to preserve the attributes on `src` so tools like `nix-update-script` work.
