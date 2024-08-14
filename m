From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Wed, 14 Aug 2024 01:17:18 +0000
Message-ID: <334274.rc1716177715@nixpkgs.nixlore.dev>
In-Reply-To: <334274.rc1715435305@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev> <334274.rc1715435305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#discussion_r1716177715
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    inherit kata-images;
> +  };
> +
> +  meta = {
> +    description = "Kata Containers is an open source project and community working to build a standard implementation of lightweight Virtual Machines (VMs) that feel and perform like containers, but provide the workload isolation and security advantages of VMs.";

I usually take this string from the description on GitHub. Does your alternate string come from somewhere official?
