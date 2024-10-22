From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: don't build with grass by default
Date: Tue, 22 Oct 2024 21:17:29 +0000
Message-ID: <350203.rc1811455039@nixpkgs.nixlore.dev>
In-Reply-To: <350203.patch.ddb45dcd05b2@nixpkgs.nixlore.dev>
References: <350203@nixpkgs.nixlore.dev> <350203.patch.ddb45dcd05b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350203#discussion_r1811455039
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -754,6 +754,8 @@
>  - `services.localtimed.enable = true` will now set `time.timeZone = null`.
>    This is to avoid silently shadowing a user's explicitly defined timezone without recognition on the user's part.
>  
> +- `qgis` and `qgis-ltr` is now built without `grass` by default. `grass` support can be enabled by setting `withGrass = true`.

```suggestion
- `qgis` and `qgis-ltr` are now built without `grass` by default. `grass` support can be enabled with `qgis.override { withGrass = true; }`.
```
I am no native speaker but `are` seems correct to me because both are now built without?
And regarding enabling support other entries include `.override` in their example code as we are describing changes in a nixos configuration context.
