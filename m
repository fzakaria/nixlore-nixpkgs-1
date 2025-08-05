From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Tue, 05 Aug 2025 09:34:33 +0000
Message-ID: <419255.c3154322124@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3154322124
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aMOPel Were issues raised with Deno about the missing info in the lockfile? (e.g. TypeScript declaration files provided in comments or in headers from esms.sh)

I made this [issue](https://github.com/issues/created?issue=denoland%7Cdeno_graph%7C594). Maybe I should have made it the main deno repo.

If you're referring to how this is handled in this build helper, then the fact is, that there is no "import from lock" functionality implemented, among other reasons, because of the missing files in the lockfile.

So a nix build with this build helper will always need a hash specified in nix.
