From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-notes: rework highlights section
Date: Tue, 20 May 2025 21:06:51 +0000
Message-ID: <408325.rc2098877244@nixpkgs.nixlore.dev>
In-Reply-To: <408325.patch.8ae93090316c@nixpkgs.nixlore.dev>
References: <408325@nixpkgs.nixlore.dev> <408325.patch.8ae93090316c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408325#discussion_r2098877244
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
> @@ -1,15 +1,15 @@
> -# Nixos 25.05 (“Warbler”, 2025.05/??) {#sec-release-25.05}
> +# NixOS 25.05 (“Warbler”, 2025.05/??) {#sec-release-25.05}

@leona-ya This heading looks incorrect:

> [Release 25.11 (“Xantusia”, 2025.11/??)](file:///nix/store/mhf7cl5y7fvyvqnasrxzkcss2l5barz5-nixos-manual-html/share/doc/nixos/release-notes.html#sec-release-25.11)
> [NixOS 25.05 (“Warbler”, 2025.05/??)](file:///nix/store/mhf7cl5y7fvyvqnasrxzkcss2l5barz5-nixos-manual-html/share/doc/nixos/release-notes.html#sec-release-25.05)
> [Release 24.11 (“Vicuña”, 2024.11/28)](file:///nix/store/mhf7cl5y7fvyvqnasrxzkcss2l5barz5-nixos-manual-html/share/doc/nixos/release-notes.html#sec-release-24.11)

![image](https://github.com/user-attachments/assets/c2c54006-1604-437d-a4f1-c798ff62d320)

Already from commit

https://github.com/NixOS/nixpkgs/commit/63455f1a21b1e5a96104379f01c7436c9af0839a

CC @adfaure @fricklerhandwerk from PR #393738
