From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: explain how to use the ff sync module with ff android
Date: Wed, 11 Jun 2025 09:18:28 +0000
Message-ID: <413380.rc2139635842@nixpkgs.nixlore.dev>
In-Reply-To: <413380.rc2135239674@nixpkgs.nixlore.dev>
References: <413380@nixpkgs.nixlore.dev> <413380.rc2135239674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413380#discussion_r2139635842
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.md b/nixos/modules/services/networking/firefox-syncserver.md
> @@ -27,13 +27,18 @@ The absolute minimal configuration for the sync server looks like this:
>  This will start a sync server that is only accessible locally. Once the services is
>  running you can navigate to `about:config` in your Firefox profile and set
>  `identity.sync.tokenserver.uri` to `http://localhost:5000/1.0/sync/1.5`. Your browser

I initially wanted to keep the flow of the original documentation, but if you find it weird, I changed it.
