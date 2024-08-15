From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Thu, 15 Aug 2024 23:39:41 +0000
Message-ID: <334274.rc1719118969@nixpkgs.nixlore.dev>
In-Reply-To: <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev> <334274.patch.4a8caa04a807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#discussion_r1719118969
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    inherit kata-images;
> +  };
> +
> +  meta = {
> +    description = "Lightweight Virtual Machines (VMs) that feel and perform like containers, but provide the workload isolation and security advantages of VMs.";

```suggestion
    description = "Lightweight Virtual Machines like containers that provide the workload isolation and security of VMs";
```

The description should not have `.` at the end. It's documented in the manual.
The description should be very concise. And does not need to match upstream, but to better convey what the package actually is about.
You can re-word the sentence again. My point is to keep it short. Ideally a single line. And eliminate any noise from it. Fewer words is better.
