From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-yarn-deps: Use proxy for http downloads if available
Date: Fri, 28 Mar 2025 17:46:36 +0000
Message-ID: <383256.rc2019092565@nixpkgs.nixlore.dev>
In-Reply-To: <383256.rc2010906018@nixpkgs.nixlore.dev>
References: <383256@nixpkgs.nixlore.dev> <383256.rc2010906018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383256#discussion_r2019092565
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -20,15 +21,31 @@ const exec = async (...args) => {
>  	return res
>  }
>  
> -const downloadFileHttps = (fileName, url, expectedHash, hashType = 'sha1') => {

The function name was not changed. The function is now a few more lines down in the file
