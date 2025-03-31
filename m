From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer, singularity: deprecate workarounds for vendorHash overriding
Date: Mon, 31 Mar 2025 08:02:44 +0000
Message-ID: <352756.rc2020570774@nixpkgs.nixlore.dev>
In-Reply-To: <352756.patch.016a24e4dc5c@nixpkgs.nixlore.dev>
References: <352756@nixpkgs.nixlore.dev> <352756.patch.016a24e4dc5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352756#discussion_r2020570774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -8,6 +8,10 @@
> 
>  - `services.rippleDataApi` has been removed, as `ripple-data-api` was broken and had not been updated since 2022.
> 
> +- `apptainer` and `singularity` deprecate the workaround of overriding `vendorHash` and related attributes via `<pkg>.overrid`,

```suggestion
- `apptainer` and `singularity` deprecate the workaround of overriding `vendorHash` and related attributes via `<pkg>.override`,
```
