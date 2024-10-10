From: "purrpurrn" <purrpurrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Thu, 10 Oct 2024 23:14:44 +0000
Message-ID: <347805.c2406198536@nixpkgs.nixlore.dev>
In-Reply-To: <347805@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#issuecomment-2406198536
X-GitHub-Login: purrpurrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turkish & Russian users can already use this PR/MR, but the quality of the module may vary. It should be good enough for now, as it is an emergency.

**Guide:**
To use Zapret:

1. In your `flake.nix`, define:
   ```nix
   inputs.zapret.url = "github:NixOS/nixpkgs/3b34229a4940f2457902ed884af16955044eee7b";
   ```

2. Add the following snippet to your Nix(OS) configuration:
   ```nix
   imports = [
     "${inputs.zapret}/nixos/modules/services/networking/zapret.nix"
   ];
   ```
