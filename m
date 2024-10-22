From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/suricata: Fix module and add to module-list
Date: Tue, 22 Oct 2024 17:31:43 +0000
Message-ID: <349826.rc1811127899@nixpkgs.nixlore.dev>
In-Reply-To: <349826.rc1809191738@nixpkgs.nixlore.dev>
References: <349826@nixpkgs.nixlore.dev> <349826.rc1809191738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349826#discussion_r1811127899
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/suricata.nix b/nixos/tests/suricata.nix
> @@ -8,7 +8,6 @@ import ./make-test-python.nix (
>        ids = {
>          imports = [
>            ../modules/profiles/minimal.nix
> -          ../modules/services/networking/suricata/default.nix

you right, not required; removed it.
