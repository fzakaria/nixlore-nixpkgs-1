From: "stefan-bordei" <stefan-bordei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2: refactor update-script and update rke2 channel versions
Date: Tue, 01 Oct 2024 16:10:54 +0000
Message-ID: <344692.rc1783146005@nixpkgs.nixlore.dev>
In-Reply-To: <344692.patch.7174e0a62765@nixpkgs.nixlore.dev>
References: <344692@nixpkgs.nixlore.dev> <344692.patch.7174e0a62765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344692#discussion_r1783146005
X-GitHub-Login: stefan-bordei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/README.md b/pkgs/applications/networking/cluster/rke2/README.md
> @@ -1,15 +1,19 @@
> [...]
>  
> -RKE2 has there own release channels, which are: `stable`, `latest` and `testing`.
> +RKE2 has three main release channels, which are: `stable`, `latest` and `testing`.
>  
> -The `stable` channel is the default channel and is recommended for production use. The `latest` channel is the latest stable release. The `testing` channel is the latest release, including pre-releases.
> +The `stable` channel is the default channel and is recommended for production use.
> +The `latest` channel is the latest stable release.
> +The `testing` channel is the latest release, including pre-releases.

```suggestion
The `stable` channel is the default channel and is recommended for production use.
The `latest` channel is the latest release.
The `testing` channel is the latest release, including pre-releases.
```
It might be confusing if we call the `latest` channel 'stable' as we also have a channel called `stable`.
