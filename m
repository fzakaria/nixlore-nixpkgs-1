From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Mon, 10 Aug 2026 08:36:06 +0000
Message-ID: <399463.rc3747882016@nixpkgs.nixlore.dev>
In-Reply-To: <399463.patch.08879391448e@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.patch.08879391448e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r3747882016
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -46,6 +46,8 @@
>  
>  - [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
>  
> +- [Checkmk-agent](https://checkmk.com), the checkmk agent to monitor *nix style systems. Available as [services.checkmk-agent](#opt-services.checkmk-agent.enable).

Afaik, upstream generally refers to agents without a `-` in the name, e.g., see the [help message in the agent script for linux](https://github.com/Checkmk/checkmk/blob/1153a22c5d6a8282bf2ff5c36cf4a5e936655fdf/agents/check_mk_agent.linux#L23).
