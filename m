From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Mon, 24 Mar 2025 20:56:09 +0000
Message-ID: <383256.rc2010914071@nixpkgs.nixlore.dev>
In-Reply-To: <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.patch.de10845dd37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2010914071
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -37,15 +54,81 @@ const downloadFileHttps = (fileName, url, expectedHash, hashType = 'sha1') => {
>  			res.on('end', () => {
>  				file.close()
>  				const h = hash.read()
> -				if (expectedHash === undefined){
> +				if (expectedHash === undefined) {

White space diff noise.
