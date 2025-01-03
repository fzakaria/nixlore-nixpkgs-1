From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtbloader: init at 1.2.2
Date: Fri, 03 Jan 2025 12:43:25 +0000
Message-ID: <365174.rc1901751394@nixpkgs.nixlore.dev>
In-Reply-To: <365174.rc1901709245@nixpkgs.nixlore.dev>
References: <365174@nixpkgs.nixlore.dev> <365174.rc1901709245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365174#discussion_r1901751394
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtbloader/package.nix b/pkgs/by-name/dt/dtbloader/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  meta = {
> +    description = "EFI driver that finds and installs DeviceTree into the UEFI configuration table";
> +    homepage = "https://github.com/TravMurav/dtbloader";
> +    changelog = "https://github.com/TravMurav/dtbloader/releases/tag/${version}";
> +    license = lib.licenses.bsd3;
> +    platforms = [
> +      "aarch64-linux"

> Yes but i agree with this commentary :
> 
> _The efi file only for aarch64 paltform, so the paltform should drop the x86-64._

Ok sure, I had missed that.
