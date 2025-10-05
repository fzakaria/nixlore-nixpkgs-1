From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Sun, 05 Oct 2025 09:19:30 +0000
Message-ID: <394028.rc2404377803@nixpkgs.nixlore.dev>
In-Reply-To: <394028.patch.d2a134d5ca6b@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.patch.d2a134d5ca6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2404377803
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -26,6 +26,8 @@
> 
> +- Chrome/Chromium and their derived browsers are now made available as [programs.chromium](#opt-programs.chromium) along with several configuration options.

```suggestion
- Chrome/Chromium and their derived browsers can now be installed by setting [programs.chromium.package](#opt-programs.chromium.package).
```
