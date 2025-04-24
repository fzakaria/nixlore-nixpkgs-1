From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pkgs/top-level/stage.nix: add pkgsLLVMLibc"
Date: Thu, 24 Apr 2025 04:19:05 +0000
Message-ID: <401317.c2826334364@nixpkgs.nixlore.dev>
In-Reply-To: <401317@nixpkgs.nixlore.dev>
References: <401317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401317#issuecomment-2826334364
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This shouldn't be a full revert of the commit but only drop `pkgsLLVMLibc`. We probably could just comment out the `pkgsLLVMLibc` and leave a comment explaining why it's commented out.

If this is how you want to handle it please open another PR.
