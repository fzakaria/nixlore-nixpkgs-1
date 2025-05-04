From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Sun, 04 May 2025 18:06:39 +0000
Message-ID: <404158.rc2072675144@nixpkgs.nixlore.dev>
In-Reply-To: <404158.r2813527967@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.r2813527967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2072675144
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -393,6 +393,8 @@
>  
>  - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
>  
> +- `plant-it` package was introduced at version 0.10.0. [Homepage](https://docs.plant-it.org/0.9.0/)

I don't think this is a good fit for the Nixpkgs release notes. We usually reserve spots here for changes that are backwards incompatible with previous releases.
