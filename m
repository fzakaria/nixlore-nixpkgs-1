From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: add `autoDeployCharts` option and use systemd-tmpfiles for content activation
Date: Wed, 15 Jan 2025 14:40:24 +0000
Message-ID: <374017.rc1916773274@nixpkgs.nixlore.dev>
In-Reply-To: <374017.patch.95b894bad77b@nixpkgs.nixlore.dev>
References: <374017@nixpkgs.nixlore.dev> <374017.patch.95b894bad77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374017#discussion_r1916773274
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -361,6 +361,8 @@
>  - The paperless module now has an option for regular automatic export of
>    documents data using the integrated document exporter.
>  
> +- `services.k3s` now provides the [](#opt-services.k3s.autoDeployCharts) option that allows to automatically deploy Helm charts via the k3s Helm controller.

```suggestion
- `services.k3s` now provides the [](#opt-services.k3s.autoDeployCharts) option that allows to automatically deploy Helm charts via the k3s Helm controller.
```

`[]` is empty. Rendering is:

![image](https://github.com/user-attachments/assets/6899dde2-6b19-4cb3-8032-d8f17c4b1a04)
