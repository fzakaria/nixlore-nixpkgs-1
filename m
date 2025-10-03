From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Add meta.sourceProvenance requirement
Date: Fri, 03 Oct 2025 17:12:42 +0000
Message-ID: <425478.rc2402698628@nixpkgs.nixlore.dev>
In-Reply-To: <425478.rc2393708601@nixpkgs.nixlore.dev>
References: <425478@nixpkgs.nixlore.dev> <425478.rc2393708601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425478#discussion_r2402698628
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -70,6 +70,7 @@ Because entries in the Nix store are inert and do nothing by themselves, package
>    * These aspects are sometimes hard to verify, in which case an upstream that is not known to be irresponsible should be considered as responsible.
>  * Source-available software should be built from source where possible.
>    Binary blobs risk supply chain attacks and vendored outdated libraries.
> +  If you cannot build from source, you will almost always have to set `meta.sourceProvenance = [ lib.sourceTypes.binaryNativeCode ]`.

Fair enough, I follow that logic. I'll remove that.
