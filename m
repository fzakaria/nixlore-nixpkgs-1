From: "crumohr" <crumohr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: refactor update-script and update rke2 channel versions
Date: Tue, 01 Oct 2024 16:48:16 +0000
Message-ID: <344692.rc1783190974@nixpkgs.nixlore.dev>
In-Reply-To: <344692.rc1783141973@nixpkgs.nixlore.dev>
References: <344692@nixpkgs.nixlore.dev> <344692.rc1783141973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344692#discussion_r1783190974
X-GitHub-Login: crumohr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
> @@ -1,15 +1,19 @@
> [...]
>  
>  > [!NOTE]
>  > Upgrade the server nodes first, one at a time. Once all servers have been upgraded, you may then upgrade agent nodes.
>  
>  ## Release Channels
>  
> -RKE2 has there own release channels, which are: `stable`, `latest` and `testing`.
> +RKE2 has three main release channels, which are: `stable`, `latest` and `testing`.

That's actually correct, there are a lot more release channels, the relevant ("main") ones are these three.
